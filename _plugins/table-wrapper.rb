# frozen_string_literal: true

# 构建时为文章中的表格外包一层容器：圆角边框由容器承担，窄屏放不下时只滚动表格自身，不撑宽页面。
# 在渲染完成后处理，不受 Jekyll 的 Markdown 缓存影响；代码块中的标签已被转义，不会误匹配。
module TableWrapper
  TABLE = %r{<table\b.*?</table>}m.freeze

  module_function

  def process(document)
    return unless document.output_ext == '.html' && document.output&.include?('<table')

    document.output = document.output.gsub(TABLE) do |table|
      %(<div class="table-wrapper" tabindex="0" role="group" aria-label="表格">#{table}</div>)
    end
  end
end

Jekyll::Hooks.register :posts, :post_render do |document|
  TableWrapper.process(document)
end
