---
layout: post
title: 国外大模型公司：为什么听来听去都是美国
date: 2026-11-24
tags: 笔记
description: OpenAI、Google、Anthropic、xAI、Meta 的来历、创始人、钱、产品与定价，以及法国、韩国、日本、阿联酋、印度的模型为什么很少被听说。资料截至 2026 年 11 月 24 日。
---

### 不是别的国家没有做，而是做出来的东西，没有走到我们面前。

上一篇写了[国内的大模型公司](/2026/10/china-llm-companies/)，这一篇写国外。我能想到的名字几乎全是美国的，于是多了一个问题：其他国家的模型去哪儿了？前半部分讲美国五家，后半部分回答这个问题。

下面按大众知名度排序：

| 公司      | 模型   | 成立                  | 总部         | 创始人 / 负责人                | 一句话                         |
| --------- | ------ | --------------------- | ------------ | ------------------------------ | ------------------------------ |
| OpenAI    | GPT    | 2015.12               | 旧金山       | Sam Altman、Greg Brockman      | 把大模型带进大众生活           |
| Google    | Gemini | 1998（DeepMind 2010） | 山景城、伦敦 | Demis Hassabis                 | 技术源头，芯片到入口全都有     |
| Anthropic | Claude | 2021.01               | 旧金山       | Dario Amodei、Daniela Amodei   | 靠编程和企业客户，上周刚上市   |
| xAI       | Grok   | 2023.03               | 加州         | Elon Musk                      | 已并入 SpaceX，靠算力和 X 平台 |
| Meta      | Muse   | 2004（FAIR 2013）     | 门洛帕克     | Mark Zuckerberg、Alexandr Wang | 放弃 Llama，推倒重来           |

数据截至 2026 年 11 月 24 日，价格为美元。标“据报道”的没有得到公司确认。

## 一、OpenAI：从非营利到万亿估值

**背景。** 2015 年以非营利组织成立，目标是让通用人工智能造福所有人。训练太烧钱，2019 年设立利润有上限的子公司并引入微软；2025 年 10 月完成重组，营利部分变成公益公司 OpenAI Group PBC，由 OpenAI 基金会控制，重组时微软约占 27%，基金会约占 26%。

**核心人物。**

- Sam Altman：CEO，原 Y Combinator 总裁。2023 年 11 月被董事会解职，5 天后复职。
- Greg Brockman：总裁，原 Stripe CTO，现在也管产品。
- Ilya Sutskever：联合创始人、原首席科学家，2024 年离开，创办 SSI。
- Elon Musk：联合创始人，2018 年退出董事会，后来起诉 OpenAI，2026 年 5 月陪审团裁定 OpenAI 胜诉。

它也是这个行业的“黄埔军校”：Anthropic、SSI、Thinking Machines 的创始人都出自这里。

**发展过程。**

| 时间    | 事件                                                         |
| ------- | ------------------------------------------------------------ |
| 2020    | GPT-3，证明“大力出奇迹”                                      |
| 2022.11 | ChatGPT 上线，引爆全球                                       |
| 2023.03 | GPT-4；次年 5 月 GPT-4o                                      |
| 2024.12 | o1，开启推理模型路线                                         |
| 2025.08 | GPT-5，同月发布开放权重的 gpt-oss                            |
| 2026.02 | 在美国开始测试广告                                           |
| 2026.06 | 秘密递交上市申请，后来推迟到 2027 年                         |
| 2026.09 | GPT-6 Astra；Altman 称 ChatGPT 周活 12 亿                    |
| 2026.11 | GPT-6.2 Astra 与 Sol，Astra 的 API 价格比 GPT-6 Astra 低两成 |

**投资。**

| 时间    | 金额                                | 主要投资方                                  | 估值             |
| ------- | ----------------------------------- | ------------------------------------------- | ---------------- |
| 2019 起 | 10 亿美元，后续约 20 亿             | 微软                                        | 未披露           |
| 2023.01 | 100 亿美元                          | 微软                                        | 290 亿美元       |
| 2024.10 | 66 亿美元                           | 微软、英伟达、软银等                        | 1570 亿美元      |
| 2025.04 | 400 亿美元                          | 软银领投                                    | 3000 亿美元      |
| 2026.03 | 1220 亿美元                         | 亚马逊 500 亿、软银 300 亿、英伟达 300 亿等 | 8520 亿美元      |
| 2026.11 | 已筹约 150 亿美元（据报道，未完成） | 未完整披露                                  | 约 1.25 万亿美元 |

**生意。** 会员订阅为主，API、企业版和广告为辅。2025 年收入约 131 亿美元，2026 年 8 月年化收入据报道超过 400 亿美元，仍在大额亏损。隐忧是网页流量份额：Similarweb 数据里，5 月已降到 53.9%。

## 二、Google：什么都有，差点起了大早赶晚集

**背景。** Transformer 论文 2017 年就出自 Google。DeepMind 2010 年成立于伦敦，2014 年被收购，做出 AlphaGo 和 AlphaFold。ChatGPT 出来以后，2023 年 4 月 Google 把 DeepMind 和 Google Brain 合并成 Google DeepMind，全力做 Gemini。

**核心人物。**

- Demis Hassabis：DeepMind 联合创始人，国际象棋神童、游戏设计师、神经科学博士，2024 年诺贝尔化学奖得主。
- Shane Legg：DeepMind 联合创始人，最早使用 AGI 这个说法的人之一。
- Koray Kavukcuoglu：Google DeepMind 高级副总裁，负责 Gemini 的技术。
- Mustafa Suleyman：DeepMind 联合创始人，如今在微软负责 AI。

**发展过程。**

| 时间    | 事件                                                         |
| ------- | ------------------------------------------------------------ |
| 2016.03 | AlphaGo 4:1 战胜李世石                                       |
| 2017    | 发表 Transformer 论文                                        |
| 2023    | 仓促推出 Bard，年底发布 Gemini 1.0                           |
| 2024.02 | Bard 改名 Gemini；Gemini 1.5 把上下文做到 100 万；开源 Gemma |
| 2025.08 | 图片模型 Nano Banana 走红                                    |
| 2025.11 | Gemini 3 Pro                                                 |
| 2026.08 | Gemini 应用月活突破 10 亿                                    |
| 2026.10 | Gemini 4 系列，11 月陆续发布 Carbon、Hydrogen、Neon          |

**投资。** 花自己的钱。2026 年三季度资本开支 513.6 亿美元，全年指引 1950 至 2050 亿；三季度自由现金流已经为负 90.7 亿。它也是重要的投资人，同时持有 Anthropic 和 SpaceX 的股份，二季度光这类股权就带来 990 亿美元账面收益，三季度又亏回 86.6 亿。

**生意。** 搜索广告养 AI，AI 又卖回给企业。三季度收入 1275.8 亿美元，同比增长 25%；Google 云 307 亿美元，同比增长 103%，还开始对外卖 TPU。它是唯一一家从芯片、云、模型到搜索、安卓、YouTube 全部自己有的公司。

## 三、Anthropic：靠编程跑出来的挑战者

**背景。** 2021 年 1 月，一批 OpenAI 的研究者因为对安全和商业化方向的分歧离开，成立公益公司 Anthropic。Claude 的消费者名气一直不如 ChatGPT，但在编程和企业市场后来居上。

**核心人物。**

- Dario Amodei：CEO，原 OpenAI 研究副总裁，GPT-2、GPT-3 的主要推动者。
- Daniela Amodei：总裁，与 Dario 是兄妹。
- Jared Kaplan：首席科学官，扩展定律（Scaling Law）论文作者，物理学家出身。
- Jack Clark、Chris Olah、Tom Brown 等：联合创始人，分别来自政策、可解释性和 GPT-3 团队。

**发展过程。**

| 时间    | 事件                                                                 |
| ------- | -------------------------------------------------------------------- |
| 2023.03 | Claude 发布                                                          |
| 2024.03 | Claude 3 三档：Haiku、Sonnet、Opus；6 月 3.5 Sonnet 在编程上出圈     |
| 2025.02 | Claude 3.7 Sonnet 与 Claude Code                                     |
| 2025.09 | 同意以 15 亿美元和解盗版书版权诉讼                                   |
| 2026.02 | 拒绝取消对大规模监控和全自主武器的限制，与美国国防部翻脸，后对簿公堂 |
| 2026.06 | Claude Fable 5、Mythos 5；Fable 一度因美国政府要求暂停，7 月恢复     |
| 2026.09 | Opus 5.5、Sonnet 5.5，10 月 Haiku 5.5                                |
| 2026.11 | Fable 5.2；19 日在纳斯达克上市，代码 ANT                             |

**投资。**

| 时间    | 金额                           | 主要投资方                            | 估值 / 市值                          |
| ------- | ------------------------------ | ------------------------------------- | ------------------------------------ |
| 2022.04 | 5.8 亿美元                     | FTX 领投，后来 FTX 破产、股份被出售   | 未披露                               |
| 2023 起 | 亚马逊累计约 80 亿美元         | 亚马逊                                | —                                    |
| 2023 起 | Google 累计约 30 亿美元        | Google                                | —                                    |
| 2025.03 | 35 亿美元                      | Lightspeed                            | 615 亿美元                           |
| 2025.09 | 130 亿美元                     | ICONIQ、Fidelity、Lightspeed          | 1830 亿美元                          |
| 2026.02 | 300 亿美元                     | GIC、Coatue                           | 3800 亿美元                          |
| 2026.05 | 650 亿美元                     | Altimeter、Dragoneer、Greenoaks、红杉 | 9650 亿美元                          |
| 2026.11 | IPO 813.4 亿 + 私募 260 亿美元 | 私募买家有英伟达、Google、微软等      | 发行价 83 美元，首日收盘约 1.76 万亿 |

这是史上最大的 IPO，超过了 6 月的 SpaceX。

**生意。** 收入大头是 API 和企业，Claude Code 是最强的抓手。2026 年前九个月收入约 332 亿美元，10 月底年化 810 亿美元。账面亏损巨大，主要来自可转债重估这类非现金项目；经营上三季度仍亏 5.67 亿，未来承诺的算力支出约 9000 亿美元。争议也不少：版权和解、与军方的官司、对中国公司蒸馏的指控，以及对使用额度的抱怨。

## 四、xAI：并进火箭公司的 AI

**背景。** Musk 2023 年 3 月创办，理由是要做“追求真相”的 AI，也是对 OpenAI 的回击。此后几乎一直在合并：2025 年 3 月收购 X（原 Twitter），2026 年 2 月自己被 SpaceX 全股票收购，7 月改名 SpaceXAI，10 月又改叫 SpaceXSI。

**核心人物。** 除了 Musk，最初的 11 位联合创始人来自 DeepMind、OpenAI、Google 等，包括 Jimmy Ba、Igor Babuschkin、Christian Szegedy、Greg Yang、吴宇怀等。到 2026 年 3 月，他们全部离开，只剩 Musk。

**发展过程。**

| 时间    | 事件                                                                 |
| ------- | -------------------------------------------------------------------- |
| 2023.11 | Grok-1，次年 3 月以 Apache 2.0 开源                                  |
| 2024    | 在孟菲斯建 Colossus 超算，以速度闻名，也因燃气轮机许可惹上争议       |
| 2025.02 | Grok 3；7 月 Grok 4                                                  |
| 2025.07 | Grok 发布反犹内容；年底又因生成深度伪造图像被多国调查                |
| 2026.02 | 并入 SpaceX，作价 2500 亿美元                                        |
| 2026.06 | SpaceX 上市，发行价 135 美元，募资约 750 亿美元；8 月完成收购 Cursor |
| 2026.09 | Grok 4.7，当前主力；Grok 5 还没有上线                                |

**投资。** 2024 年两轮各 60 亿美元，估值从 240 亿到约 500 亿；2025 年债股合计 100 亿；并入 SpaceX 后，钱来自股市和火箭、星链的现金流。10 月 20 日 SpaceX 市值约 2 万亿美元。

**生意。** 2026 年三季度 SpaceX 的 AI 部门收入 75.6 亿美元，同比涨了八倍多，但大头是算力出租和 Cursor，不是 Grok 本身。单季资本开支约 196 亿美元，八成以上给了 AI。

## 五、Meta：放弃 Llama，推倒重来

**背景。** 2013 年成立 FAIR，请来 Yann LeCun，开源了 PyTorch。2023 年的 Llama 让全世界第一次有了像样的开放模型，Llama 4 却在 2025 年 4 月口碑翻车，Zuckerberg 决定重来。

**核心人物。**

- Mark Zuckerberg：创始人、CEO，亲自挖人。
- Alexandr Wang：首席 AI 官，1997 年生，Scale AI 创始人。2025 年 6 月 Meta 花约 143 亿美元买下 Scale AI 49% 股份，顺带把人请来。
- Yann LeCun：图灵奖得主，2025 年 11 月离开，创办 AMI Labs，主攻世界模型。

**发展过程。**

| 时间    | 事件                                                                            |
| ------- | ------------------------------------------------------------------------------- |
| 2023.02 | Llama，7 月 Llama 2 可商用                                                      |
| 2025.04 | Llama 4                                                                         |
| 2025.06 | 成立 Meta Superintelligence Labs，高价抢人；10 月又裁掉约 600 个岗位            |
| 2026.04 | Muse Spark，取代 Llama 驱动 Meta AI，起初闭源                                   |
| 2026.08 | 开源 300 亿参数的 Muse Glimmer                                                  |
| 2026.10 | Muse Wonder，自称首个前沿模型；随后开放 Muse Spark 权重，816B 总参数 / 42B 激活 |

**投资。** 花广告的钱。2026 年三季度收入 646 亿美元，同比增长 26%；资本开支 349.1 亿，超过了经营现金流，自由现金流转负 21 亿。全年资本开支 1350 至 1450 亿。

**生意。** 社交应用里的 Meta AI 免费，用来留住用户和卖广告。新的个人助理 Muse 在美国和加拿大有 1000 多万人开通，开始尝试收费。

## 六、美国的其他玩家

| 公司              | 模型 / 产品  | 现状                                                          |
| ----------------- | ------------ | ------------------------------------------------------------- |
| 微软              | MAI、Copilot | 与 OpenAI 松绑后自己训练，11 月 17 日一次发布六个模型         |
| 亚马逊            | Nova         | 自研存在感弱，真正的筹码是同时投了 Anthropic 和 OpenAI        |
| 英伟达            | Nemotron     | 6 月开源 Nemotron 3 Ultra，550B / 55B，用模型带动卖卡         |
| SSI               | 未发布       | Sutskever 创办，2025 年估值 320 亿美元，至今没有产品          |
| Thinking Machines | Inkling      | 原 OpenAI CTO Mira Murati 创办，开放权重                      |
| Reflection AI     | Beam         | 原 DeepMind 研究者创办，10 月发布首个开放模型，要对标中国开源 |

## 七、产品、定价与模型

### 产品怎么收费

| 公司      | 产品               | 用途                                 | 免费部分                                 | 付费价格（每月）                           |
| --------- | ------------------ | ------------------------------------ | ---------------------------------------- | ------------------------------------------ |
| OpenAI    | ChatGPT            | 聊天、搜索、图片、研究、办公         | 文字聊天不限量（有滥用限制），可能有广告 | Go 8、Plus 20、Pro 100 / 200 / 500         |
| OpenAI    | Codex              | 编程 Agent                           | 免费版有少量额度                         | 含在付费版里                               |
| Google    | Gemini             | 聊天、图片、视频，打通 Google 全家桶 | 日常使用免费                             | Plus 4.99、Pro 19.99、Ultra 99.99 / 199.99 |
| Anthropic | Claude             | 聊天、写作、文件、数据分析           | 免费，只能用 Sonnet 和 Haiku             | Pro 20、Max 100、Ultra 200                 |
| Anthropic | Claude Code        | 编程 Agent                           | 无                                       | 从 Pro 起包含                              |
| xAI       | Grok               | 聊天、实时搜索 X、图片视频           | 免费，限量                               | Plus 8、Premium 30、Super 100、Ultra 200   |
| Meta      | Meta AI            | WhatsApp、Instagram 里的助手         | 免费                                     | 部分国家测试 7.99 起的会员                 |
| Meta      | Muse / Muse Code   | 个人助理 / 编程 Agent                | Muse 免费限量，Muse Code 未查到          | Muse 20、100；Muse Code 50、200            |
| Mistral   | Vibe（原 Le Chat） | 聊天、编程，主打欧洲数据合规         | 免费，限量                               | Pro 14.99，Team 每人 24.99                 |

20 美元是所有人默认的“标准价”，再往上是 100、200 的重度用户档。和国内比，豆包标准版 68 元、千问 19 元、DeepSeek 免费，价格差了不止一个档次。Grok 和 Meta 的价格来自媒体和第三方整理。

### 模型做什么、API 多少钱

每百万 tokens 的输入 / 输出价格，标准档，不含缓存和批量折扣。

| 公司      | 模型              | 用途                       | API 价格                       | 权重                 |
| --------- | ----------------- | -------------------------- | ------------------------------ | -------------------- |
| OpenAI    | GPT-6.2 Astra     | 旗舰，复杂专业工作与科研   | 8 / 40                         | 闭源                 |
| OpenAI    | GPT-6.2 Sol       | 日常主力                   | 2 / 10                         | 闭源                 |
| OpenAI    | GPT-6 Luna        | 便宜、快                   | 0.1 / 0.5                      | 闭源                 |
| Google    | Gemini 4 Carbon   | 旗舰                       | 2 / 10，12 月起 4 / 20         | 闭源                 |
| Google    | Gemini 4 Neon     | 均衡主力                   | 3 / 15                         | 闭源                 |
| Google    | Gemini 4 Hydrogen | 轻量，API 有免费额度       | 1.5 / 7.5                      | 闭源                 |
| Google    | Gemma             | 本地部署                   | 自行部署                       | 开放                 |
| Anthropic | Claude Fable 5.2  | 最强档，长程复杂任务       | 8 / 40                         | 闭源                 |
| Anthropic | Claude Opus 5.5   | 复杂推理与编程             | 4 / 20                         | 闭源                 |
| Anthropic | Claude Sonnet 5.5 | 大多数生产任务             | 2 / 10                         | 闭源                 |
| Anthropic | Claude Haiku 5.5  | 简单任务                   | 0.1 / 0.5（10 万 tokens 以内） | 闭源                 |
| xAI       | Grok 4.7          | 主力，编程与 Agent         | 2 / 6（20 万 tokens 以内）     | 闭源                 |
| Meta      | Muse Wonder       | 旗舰                       | 4 / 20                         | 闭源                 |
| Meta      | Muse Spark Open   | 开放版主力                 | 自行部署                       | 开放                 |
| Mistral   | Mistral Large 4   | 旗舰，1T / 52B，原生多模态 | 0.7 / 2.1                      | 开放，云服务商需授权 |
| 英伟达    | Nemotron 3 Ultra  | 企业自部署                 | 自行部署                       | 开放                 |

旗舰档挤在 8 / 40，主力档挤在 2 / 10，竞争已经把价格压成了一条线。DeepSeek V4.1-Flash 高峰时段是 2 / 8 元人民币，大约是这些主力档的七分之一到九分之一。

## 八、其他国家有谁

其实有，而且不少：

| 国家         | 公司 / 机构                 | 模型                             | 规模与现状                                                                        |
| ------------ | --------------------------- | -------------------------------- | --------------------------------------------------------------------------------- |
| 法国         | Mistral AI                  | Mistral Large 4、Vibe            | 2023 年成立，创始人来自 DeepMind 和 Meta；9 月融资约 30 亿欧元，估值约 210 亿欧元 |
| 加拿大、德国 | Cohere + Aleph Alpha        | Command A+、North                | 9 月签约合并，估值约 200 亿美元，待监管批准；只做企业                             |
| 韩国         | SK Telecom、Upstage、LG     | A.X、Solar、EXAONE 等            | 政府办“主权模型”淘汰赛，Naver 一轮出局，目前剩三家，2027 年初选出两家             |
| 日本         | Sakana AI                   | 模型融合、AI Scientist           | Transformer 作者之一 Llion Jones 参与创办，估值约 26.5 亿美元                     |
| 日本         | NTT、软银、PFN、富士通、NEC | tsuzumi 2、Sarashina 3、PLaMo 等 | 数字厅选国产模型供政府试用，tsuzumi 2 为 30B，单卡可跑                            |
| 阿联酋       | TII、MBZUAI / G42           | Falcon、K2 Think                 | 政府出资，全部开放，但芯片靠美国                                                  |
| 印度         | Sarvam AI                   | Sarvam-105B                      | 支持 22 种印度语言，6 月融资 2.34 亿美元，估值 15 亿                              |
| 以色列       | AI21 Labs                   | Jamba                            | 2017 年成立，2023 年估值约 14 亿美元，近期声音不大                                |
| 瑞士         | 公共科研机构                | Apertus                          | 数据和训练过程完全公开，Apache 2.0                                                |
| 新加坡       | AI Singapore                | SEA-LION                         | 在别家开放模型上做东南亚语言                                                      |
| 俄罗斯       | Sber                        | GigaChat                         | 主要服务国内                                                                      |

## 九、为什么很少听说他们

### 1. 芯片不在他们手里

Epoch AI 用海关数据估算，2022 年到 2026 年 6 月，全球累计到货的 AI 芯片约相当于 2740 万张 H100：

| 地区     | 份额        |
| -------- | ----------- |
| 美国     | 72%         |
| 中国     | 10%         |
| 欧盟     | 5%          |
| 马来西亚 | 2%          |
| 其他各国 | 都不超过 2% |

而且差距还在拉大，2026 年上半年新增算力有 78% 去了美国。做大模型第一步就是有卡，大多数国家卡在第一步。

### 2. 钱的数量级不一样

斯坦福 AI Index 2026 统计的 2025 年 AI 私人投资（亿美元）：

| 国家   | 金额   |
| ------ | ------ |
| 美国   | 2858.8 |
| 中国   | 124.1  |
| 英国   | 59.0   |
| 法国   | 43.6   |
| 加拿大 | 42.8   |
| 印度   | 40.9   |
| 德国   | 38.9   |
| 以色列 | 35.8   |
| 韩国   | 17.8   |
| 日本   | 11.1   |

换个比法：Meta 一个季度的资本开支是 349 亿美元，比英、法、加、印、德、以、韩、日八国一年的 AI 私人投资加起来还多。OpenAI 一轮融 1220 亿美元，欧洲最强的 Mistral 一轮融 30 亿欧元。（中国这一列不含政府引导基金，实际投入更高。）

### 3. 结果就是模型数量悬殊

同一份报告里，2025 年的“知名模型”，美国 59 个，中国 35 个，韩国 8 个，加拿大、法国、英国、新加坡各 1 个，整个欧洲 2 个。没有模型上榜，自然没有新闻。

### 4. 人和公司被美国吸走了

很多“美国模型”其实不是纯美国血统：

- DeepMind 是英国公司，至今总部在伦敦，但它姓 Google。
- 第一代 Llama 的重要作者 Guillaume Lample、Timothée Lacroix 是法国人，后来离开 Meta，回巴黎办了 Mistral。
- 深度学习的源头之一在加拿大，Hinton、Bengio 都在那里，Ilya Sutskever 也毕业于多伦多大学，公司却开在美国。
- 乔治城大学 CSET 的研究显示，在美国读 AI 博士的国际学生，八成以上毕业五年后还留在美国。

所以不是其他国家没有贡献，而是他们的贡献挂上了美国公司的牌子。

### 5. 没有入口，也没有大市场

美国公司手里有搜索、手机系统、浏览器、办公软件、云和社交网络，模型做出来当天就能送到十亿人面前，英语又一次覆盖全球。欧洲有 27 套监管和二十多种语言；日本、韩国的母语市场本身就不大。

结果连本土用户都用美国的：8 月欧洲可识别的 AI 聊天机器人引荐流量，79% 来自 ChatGPT；Mistral 今年前五个月在欧洲只有 0.24%，在法国本土也只有 0.85%。

### 6. 他们的目标本来就不是让我们听说

多数国家做的叫“主权 AI”：不求全球第一，只求医院、政府、军队和银行有一个放在自己机房里、懂本国语言、不会被别人断供的模型。Cohere 只卖企业，NTT 追求单卡可跑，Sarvam 通过 WhatsApp 做印度语言的医疗咨询，Apertus 追求完全透明。这些成功与否，都不会出现在排行榜和热搜里。

### 7. 有了开源，很多国家不必从头训练

训练一次前沿模型，据估计已经要十亿美元以上，而 Llama、Qwen、DeepSeek、Mistral 的权重可以直接下载。SEA-LION 就是在别家的开放模型上继续训练，阿联酋第一版 K2 Think 也以 Qwen 为底座，第二版才换成自研的。对小国来说这很理性，但名字就记在了别人头上。

### 8. 我们自己的信息也有过滤

中文媒体的注意力几乎都在中美竞争上，榜单也按英文和代码能力排名，阿拉伯语、印地语、韩语做得好不加分。更何况 OpenAI、Anthropic、Google 都没有在中国大陆正式提供服务，我们是靠关注度才知道它们的，知名度不够的就更到不了眼前。

### 那中国为什么是例外

对照上面几条就清楚了：有十四亿人的单一语言市场，有阿里、字节、腾讯这种自带流量和现金的公司，有庞大的工程师群体，美国产品又基本进不来，留出了整块市场。缺的是芯片，于是被逼着在架构和成本上下功夫。中国不是“其他国家”的样板，而是唯一一个凑齐了大部分条件的例外。

还有一点：其他国家在别的方向并不弱。图像有德国的 Black Forest Labs，语音有起家于欧洲的 ElevenLabs，翻译有德国的 DeepL，视频数字人有英国的 Synthesia，编程应用有瑞典的 Lovable。它们做的是不需要几十万张卡的生意。

## 十、放在一起看

| 公司      | 钱从哪里来                   | 主要收入         | 最强的地方                 | 最大的隐忧               |
| --------- | ---------------------------- | ---------------- | -------------------------- | ------------------------ |
| OpenAI    | 软银、亚马逊、英伟达、微软   | 会员、API、广告  | 品牌与 12 亿周活           | 烧钱、份额下滑、待上市   |
| Google    | 搜索广告                     | 广告、云、会员   | 全栈：芯片、云、模型、入口 | 现金流转负、动自己的搜索 |
| Anthropic | 股市、亚马逊、Google、英伟达 | API、企业、会员  | 编程与企业客户             | 算力承诺、估值、争议     |
| xAI       | SpaceX                       | 算力出租、Cursor | 建算力的速度               | 人才流失、内容失控       |
| Meta      | 社交广告                     | 广告             | 用户与分发                 | 模型落后、投入过猛       |

关系也很乱：英伟达投 OpenAI 和 Anthropic，它们转身买英伟达的卡；亚马逊同时投这两家；Google 既是 Anthropic 的股东，又是它的云供应商和对手；SpaceX 一边做 Grok，一边把算力租给别人。钱在几家公司之间转圈，账面收入和估值一起变大，这也是人们担心泡沫的原因。

## 十一、几点看法

1. **大模型是资本密集型行业，不是互联网创业。** 它更像芯片制造和航空发动机，最后全世界只剩两三个国家能做全套，并不奇怪。
2. **美国的优势是体系，不只是聪明人。** 聪明人来自全世界，是美国的资本、芯片和平台把他们组织到了一起。
3. **主权 AI 会有，但大多数会长在别人的底座上。** 能自己选择用谁、能随时换掉，可能比从头训练更现实。
4. **开放权重的重心正在移动。** Meta 转身、欧洲只有 Mistral，最常被拿来当底座的，越来越多是 Qwen 和 DeepSeek。这可能是中国模型在海外最大的影响力。
5. **听没听说过，和有没有用，是两回事。** 一个只会说泰米尔语、在村里回答看病问题的模型，我永远不会听说，但对那里的人来说，它就是最好的模型。

## 参考资料

- OpenAI：[维基百科](https://en.wikipedia.org/wiki/OpenAI)、[API 价格](https://developers.openai.com/api/docs/pricing)、[套餐](https://chatgpt.com/pricing)、[11 月融资](https://techcrunch.com/2026/11/06/openai-reportedly-raises-an-additional-11-billion-at-a-1-25-trillion-valuation/)、[IPO 与收入梳理](https://www.cmcmarkets.com/en-gb/ipo-trading/open-ai-ipo)、[GPT-6.2](https://community.openai.com/t/gpt-6-2-astra-and-sol-are-now-available/1417531)
- Google：[Google DeepMind](https://en.wikipedia.org/wiki/Google_DeepMind)、[Gemini](<https://en.wikipedia.org/wiki/Gemini_(language_model)>)、[API 价格](https://aistudio.google.com/docs/pricing)、[三季度财报](https://www.cnbc.com/2026/10/28/alphabet-googl-earnings-q3-2026.html)
- Anthropic：[维基百科](https://en.wikipedia.org/wiki/Anthropic)、[套餐](https://claude.com/pricing)、[API 价格](https://platform.claude.com/docs/en/about-claude/pricing)、[融资历史](https://aibusinessweekly.net/p/anthropic-valuation)、[上市首日](https://www.cnn.com/2026/11/19/business/live-news/anthropic-ipo)
- xAI：[SpaceXAI](https://en.wikipedia.org/wiki/SpaceXAI)、[API 价格](https://docs.x.ai/docs/models)、[订阅价格](https://geotoolbox.ai/blog/grok-pricing)、[SpaceX 三季度](https://investinglive.com/stocks/spacex-beats-q3-forecasts-across-all-three-segments-as-ai-revenue-tops-7-5-billion/)
- Meta：[MSL](https://en.wikipedia.org/wiki/Meta_Superintelligence_Labs)、[Muse Wonder](https://techcrunch.com/2026/10/12/meta-releases-its-first-frontier-model-muse-wonder/)、[Muse 收费](https://www.cnbc.com/2026/10/12/meta-muse-wonder-ai-model-agent.html)、[三季度财报](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/default.aspx)
- 其他国家：[Mistral AI](https://en.wikipedia.org/wiki/Mistral_AI)、[Mistral Large 4](https://mistral.ai/news/mistral-large-4-oss/)、[Cohere 与 Aleph Alpha](https://siliconangle.com/2026/09/16/cohere-and-aleph-alpha-agree-to-merge-in-reported-20b-deal/)、[韩国淘汰赛](https://www.koreaherald.com/article/10854743)、[Sakana AI](https://en.wikipedia.org/wiki/Sakana_AI)、[日本国产模型](https://www.issoh.co.jp/tech/details/11305/)、[Sarvam AI](https://en.wikipedia.org/wiki/Sarvam_AI)、[Apertus](<https://en.wikipedia.org/wiki/Apertus_(LLM)>)、[SEA-LION](https://docs.sea-lion.ai/models/sea-lion-v4/apertus-sea-lion-v4-8b)
- 原因与数据：[Epoch AI：芯片去了哪里](https://epoch.ai/latest/introducing-the-ai-chip-imports-explorer)、[AI Index 2026](https://hai.stanford.edu/ai-index/2026-ai-index-report)、[卡内基：主权 AI 的早期教训](https://carnegieendowment.org/research/2026/06/early-lessons-in-the-pursuit-of-sovereign-ai)、[Bruegel：欧洲算力缺口](https://www.bruegel.org/policy-brief/how-can-europe-address-its-pressing-ai-compute-infrastructure-shortfall)、[Mistral 在欧洲的流量](https://seranking.com/blog/mistral-ai-traffic-research/)、[CSET：AI 博士去留](https://cset.georgetown.edu/publication/keeping-top-ai-talent-in-the-united-states/)、[各国聊天机器人份额](https://diploria.ai/resources/ai-platforms/ai-chatbot-market-share-by-country)
