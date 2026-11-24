# frozen_string_literal: true

require 'cgi'
require 'kramdown'

# 构建时把文章中的 $$...$$ 公式转换为浏览器原生支持的 MathML，页面无需再加载公式脚本和字体。
# 只实现博客用得到的 LaTeX 子集；遇到不认识的命令直接让构建失败，避免悄悄输出错误的公式。
# Jekyll 按正文内容缓存 Markdown 结果，不感知插件变化；修改本文件后需先执行 bundle exec jekyll clean 再构建。
module MathMathml
  class Error < StandardError; end

  IDENTIFIERS = {
    'alpha' => 'α', 'beta' => 'β', 'gamma' => 'γ', 'delta' => 'δ', 'epsilon' => 'ε', 'zeta' => 'ζ', 'eta' => 'η',
    'theta' => 'θ', 'lambda' => 'λ', 'mu' => 'μ', 'pi' => 'π', 'rho' => 'ρ', 'sigma' => 'σ', 'psi' => 'ψ',
    'Gamma' => 'Γ', 'Lambda' => 'Λ', 'infty' => '∞'
  }.freeze
  OPERATORS = {
    'times' => '×', 'cdot' => '·', 'approx' => '≈', 'ne' => '≠', 'le' => '≤', 'ge' => '≥', 'to' => '→', 'in' => '∈',
    'cdots' => '⋯', 'ldots' => '…', 'pm' => '±', 'Rightarrow' => '⇒'
  }.freeze
  # 行间公式中上下限写在符号正上方和正下方的算子。
  LARGE_OPERATORS = { 'sum' => '∑', 'prod' => '∏' }.freeze
  FUNCTIONS = %w[ln log sin cos lim].freeze
  SPACES = { ',' => '0.17em', ';' => '0.28em', 'quad' => '1em', 'qquad' => '2em' }.freeze
  ENVIRONMENTS = {
    'aligned' => { column_align: %w[right left], fence: nil },
    'cases' => { column_align: %w[left left], fence: '{' }
  }.freeze
  TOKEN = /\\[A-Za-z]+|\\.|\d+(?:\.\d+)?|\s+|./m.freeze

  # 递归下降解析器，逐个记号生成 MathML 片段。
  class Parser
    def initialize(source, block)
      @source = source
      @block = block
      # 花括号等结构记号与空白无关；\text 的内容需保留空格，因此空白在解析时再跳过。
      @tokens = source.scan(TOKEN)
      @position = 0
    end

    def parse
      body = row([])
      fail!("多余的 #{peek}") if peek
      body
    end

    private

    def fail!(message)
      raise Error, "公式无法转换（#{message}）：#{@source.strip}"
    end

    def skip_spaces
      @position += 1 while @tokens[@position]&.match?(/\A\s+\z/)
    end

    def peek
      skip_spaces
      @tokens[@position]
    end

    def take
      token = peek
      @position += 1
      token || fail!('公式提前结束')
    end

    def expect(token)
      actual = take
      fail!("期望 #{token}，实际是 #{actual}") unless actual == token
    end

    def row(stops)
      nodes = []
      nodes << scripted until peek.nil? || stops.include?(peek)
      nodes.size == 1 ? nodes.first : "<mrow>#{nodes.join}</mrow>"
    end

    def group
      # LaTeX 中 x^12 只取 1 作上标，容易误写；多位数字必须显式加花括号。
      fail!("#{peek} 需要加花括号") if peek&.match?(/\A\d{2,}/)
      return atom.first unless peek == '{'

      take
      content = row(['}'])
      expect('}')
      content
    end

    def scripted
      base, stacked = atom
      lower = upper = nil
      while %w[_ ^].include?(peek)
        if take == '_'
          lower = group
        else
          upper = group
        end
      end
      return base unless lower || upper

      stacked &&= @block
      if lower && upper
        tag = stacked ? 'munderover' : 'msubsup'
        "<#{tag}>#{base}#{lower}#{upper}</#{tag}>"
      elsif lower
        tag = stacked ? 'munder' : 'msub'
        "<#{tag}>#{base}#{lower}</#{tag}>"
      else
        tag = stacked ? 'mover' : 'msup'
        "<#{tag}>#{base}#{upper}</#{tag}>"
      end
    end

    # 返回 [MathML, 上下限是否堆叠]。
    def atom
      token = take
      case token
      when '{'
        content = row(['}'])
        expect('}')
        [content, false]
      when /\A\d/ then ["<mn>#{token}</mn>", false]
      when /\A[A-Za-z]\z/ then ["<mi>#{token}</mi>", false]
      when '-' then [minus, false]
      when "'" then ['<mo>′</mo>', false]
      when '(', ')', '[', ']', '|' then [%(<mo stretchy="false">#{token}</mo>), false]
      when /\A[+=<>,:\/!]\z/ then ["<mo>#{CGI.escapeHTML(token)}</mo>", false]
      when /\A\\/ then command(token[1..])
      else fail!("不支持的字符 #{token}")
      end
    end

    def command(name)
      if IDENTIFIERS.key?(name) then ["<mi>#{IDENTIFIERS[name]}</mi>", false]
      elsif OPERATORS.key?(name) then ["<mo>#{OPERATORS[name]}</mo>", false]
      elsif LARGE_OPERATORS.key?(name) then ["<mo>#{LARGE_OPERATORS[name]}</mo>", true]
      elsif FUNCTIONS.include?(name) then [function(name), false]
      # 竖线在 Markdown 中会被识别为表格分隔符，绝对值请写 \lvert 和 \rvert。
      elsif name == 'lvert' then ['<mo form="prefix" stretchy="false">|</mo>', false]
      elsif name == 'rvert' then ['<mo form="postfix" stretchy="false">|</mo>', false]
      elsif SPACES.key?(name) then [%(<mspace width="#{SPACES[name]}"></mspace>), false]
      else structure(name)
      end
    end

    # 当前记号之前是否已有一个操作数（变量、数字或闭括号），用于区分减号与负号、判断函数名前是否补间距。
    def after_operand?
      token = @tokens[0...(@position - 1)].reverse_each.find { |item| !item.match?(/\A\s+\z/) }
      return false unless token

      token.match?(/\A(?:[A-Za-z0-9)\]}'!])/) || IDENTIFIERS.key?(token.delete_prefix('\\')) || token == '\rvert'
    end

    # 浏览器只把行首的减号当作负号，括号或等号后的负号需显式声明，否则两侧会多出空隙。
    def minus
      after_operand? ? '<mo>−</mo>' : '<mo form="prefix">−</mo>'
    end

    # 函数名与相邻的变量、数字之间补一点间距，避免 b\ln x 粘成一串。
    def function(name)
      before = after_operand? ? '<mspace width="0.17em"></mspace>' : ''
      after = peek&.match?(/\A(?:[A-Za-z0-9]|\\(?!left))/) ? '<mspace width="0.17em"></mspace>' : ''
      "<mrow>#{before}<mi>#{name}</mi>#{after}</mrow>"
    end

    def structure(name)
      case name
      when 'frac' then ["<mfrac>#{group}#{group}</mfrac>", false]
      when 'binom'
        [%(<mrow><mo>(</mo><mfrac linethickness="0">#{group}#{group}</mfrac><mo>)</mo></mrow>), false]
      when 'sqrt' then ["<msqrt>#{group}</msqrt>", false]
      when 'text' then ["<mtext>#{CGI.escapeHTML(raw_group)}</mtext>", false]
      when 'operatorname' then [%(<mi mathvariant="normal">#{CGI.escapeHTML(raw_group)}</mi>), false]
      when 'left' then [fenced, false]
      when 'begin' then [environment(raw_group), false]
      else fail!("不支持的命令 \\#{name}")
      end
    end

    def raw_group
      expect('{')
      content = +''
      while @tokens[@position] && @tokens[@position] != '}'
        content << @tokens[@position]
        @position += 1
      end
      expect('}')
      content
    end

    def fenced
      open = take
      content = row(['\\right'])
      expect('\\right')
      "<mrow><mo>#{fence(open)}</mo>#{content}<mo>#{fence(take)}</mo></mrow>"
    end

    def fence(token)
      return '' if token == '.'
      return token.delete('\\') if ['(', ')', '[', ']', '|', '\\{', '\\}'].include?(token)

      fail!("不支持的括号 #{token}")
    end

    def environment(name)
      settings = ENVIRONMENTS[name] || fail!("不支持的环境 #{name}")
      rows = [[]]
      loop do
        rows.last << row(['&', '\\\\', '\\end'])
        separator = take
        break if separator == '\\end'

        rows << [] if separator == '\\\\'
      end
      closing = raw_group
      fail!("环境 #{name} 与 #{closing} 不匹配") unless closing == name
      table(rows, settings)
    end

    def table(rows, settings)
      aligns = settings[:column_align]
      body = rows.map do |cells|
        columns = cells.each_with_index.map do |cell, index|
          %(<mtd class="math-#{aligns[index % aligns.size]}">#{cell}</mtd>)
        end
        "<mtr>#{columns.join}</mtr>"
      end
      content = %(<mtable displaystyle="true">#{body.join}</mtable>)
      settings[:fence] ? "<mrow><mo>#{settings[:fence]}</mo>#{content}</mrow>" : content
    end
  end

  module_function

  # kramdown 公式引擎入口。行间公式外包一层容器，窄屏下由容器横向滚动。
  def call(_converter, element, _options)
    block = element.options[:category] == :block
    body = Parser.new(element.value, block).parse
    source = CGI.escapeHTML(element.value.strip.gsub(/\s+/, ' '))
    semantics = "<semantics>#{body}<annotation encoding=\"application/x-tex\">#{source}</annotation></semantics>"
    return %(<math>#{semantics}</math>) unless block

    %(<div class="math-block" tabindex="0" role="group" aria-label="公式"><math display="block">#{semantics}</math></div>\n)
  end
end

# Jekyll 会为非默认的引擎名强制加载同名 gem，因此直接替换默认的 mathjax 引擎，无需改动 _config.yml。
Kramdown::Converter.add_math_engine(:mathjax, MathMathml)
