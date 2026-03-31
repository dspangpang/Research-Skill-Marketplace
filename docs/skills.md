# 📚 Skill Catalog / 技能目录

> Full documentation for all available skills in the Research Skill Marketplace.
>
> 所有可用技能的完整文档。

---

## 📊 paper-analysis / paper-analysis-zh

**Deep Academic Analysis / 论文深度分析**

| | English | 中文 |
|:--|:--|:--|
| Plugin | `paper-analysis` | `paper-analysis-zh` |
| Install | `/plugin install paper-analysis@catvinci-research-skills` | `/plugin install paper-analysis-zh@catvinci-research-skills` |

### What it does / 功能说明

Generates a comprehensive 7-section academic analysis report from a research paper. Designed for researchers who want a thorough understanding without reading the full paper.

基于论文生成 7 部分完整学术分析报告，适合想快速深入了解论文的研究者。

### Output Structure / 输出结构

| # | Section | 章节 |
|:-:|:--|:--|
| 0 | Abstract | 摘要翻译 |
| 1 | Motivation (research context, pain points, core hypothesis) | 方法动机（研究背景、痛点、核心假设） |
| 2 | Method Design (pipeline, module architecture, formulas) | 方法设计（流程、模块结构、公式解释） |
| 3 | Comparison with Other Methods (differences, innovations, comparison table) | 与其他方法对比（区别、创新点、对比表格） |
| 4 | Experimental Results (setup, key results, limitations) | 实验表现（设计、关键结果、局限性） |
| 5 | Learning & Application (open-source, implementation, transfer potential) | 学习与应用（开源情况、实现细节、迁移潜力） |
| 6 | Summary (one-liner, quick pipeline) | 总结（一句话核心、速记流程） |

### Trigger Examples / 触发示例

```
"Analyze this paper in detail"
"Help me understand this paper thoroughly"
"What does this paper do?"
"帮我深度分析这篇论文"
"这篇论文讲了什么"
"详细解读一下"
```

---

## 🧠 paper-mindmap / paper-mindmap-zh

**Visual Paper Structure / 论文思维导图**

| | English | 中文 |
|:--|:--|:--|
| Plugin | `paper-mindmap` | `paper-mindmap-zh` |
| Install | `/plugin install paper-mindmap@catvinci-research-skills` | `/plugin install paper-mindmap-zh@catvinci-research-skills` |

### What it does / 功能说明

Generates Mermaid-based mindmaps and flowcharts from research papers. Renders natively in Claude — no plugins needed. Users can also copy the code to [mermaid.live](https://mermaid.live) for further editing.

基于论文生成 Mermaid 思维导图与流程图，在 Claude 中即时渲染，无需任何插件。也可复制到 [mermaid.live](https://mermaid.live) 进一步编辑。

### Output Types / 输出类型

| Type | Description | 说明 |
|:--|:--|:--|
| **Mindmap** (default) | Branches: Problem, Method, Experiments, Contributions, Limitations | 分支：问题、方法、实验、贡献、局限 |
| **Flowchart** (optional) | Method pipeline: Input → Steps → Output → Key Result | 方法流程：输入 → 步骤 → 输出 → 关键指标 |

### Trigger Examples / 触发示例

```
"Generate a mindmap for this paper"
"Visualize this paper"
"Draw a diagram of the method"
"生成思维导图"
"画个结构图"
"帮我可视化一下这篇论文"
```

---

## 🔍 paper-review / paper-review-zh

**Peer Review Report / 论文审稿意见**

| | English | 中文 |
|:--|:--|:--|
| Plugin | `paper-review` | `paper-review-zh` |
| Install | `/plugin install paper-review@catvinci-research-skills` | `/plugin install paper-review-zh@catvinci-research-skills` |

### What it does / 功能说明

Generates a structured peer review report in the style of a top-venue (NeurIPS, ICML, CVPR) reviewer. Includes scoring, strengths, weaknesses, questions, and a final recommendation.

以顶会审稿人视角生成结构化审稿意见，包含评分、优缺点分析、提问与最终建议。

### Output Structure / 输出结构

| # | Section | 章节 |
|:-:|:--|:--|
| — | Paper info + Overall Score (1-10) | 论文信息 + 总体评分（1-10） |
| 1 | Summary (3-5 sentences, objective) | 摘要总结（3-5句，客观） |
| 2 | Strengths (3-5 items with evidence) | 优点（3-5条，附具体证据） |
| 3 | Weaknesses (3-5 items with suggestions) | 弱点（3-5条，附改进建议） |
| 4 | Questions for Authors (3-5 questions) | 给作者的问题（3-5个） |
| 5 | Minor Comments (optional) | 细节建议（可选） |
| 6 | Summary Decision (Accept → Reject) | 总结决定（接收 → 拒绝） |

### Scoring Guide / 评分参考

| Score | Decision | 决定 |
|:-:|:--|:--|
| 8-10 | Strong Accept | 强接收 |
| 6-7 | Conditional Accept | 有条件接收 |
| 4-5 | Major Revision | 大修 |
| 1-3 | Reject | 拒绝 |

### Trigger Examples / 触发示例

```
"Write a peer review for this paper"
"What are the strengths and weaknesses?"
"Is this paper good enough for NeurIPS?"
"帮我审稿"
"这篇论文有什么问题"
"写一份审稿意见"
```

---

## 📢 paper-promo / paper-promo-zh

**Promotional Content / 论文宣传推广**

| | English | 中文 |
|:--|:--|:--|
| Plugin | `paper-promo` | `paper-promo-zh` |
| Install | `/plugin install paper-promo@catvinci-research-skills` | `/plugin install paper-promo-zh@catvinci-research-skills` |

### What it does / 功能说明

Transforms a research paper into various promotional formats for author self-promotion, lab outreach, and science communication.

将论文转化为多种宣传格式，适合作者自我推广、实验室宣传和科普传播。

### Output Formats / 输出格式

| Format | Description | 说明 |
|:--|:--|:--|
| 🐦 **Social Media Post** | Twitter/X thread, 3-5 tweets, ≤280 chars each | 推文线程，3-5条 |
| 📱 **Blog Summary** | 500-800 words, engaging for general audience | 公众号/博客摘要，面向大众 |
| 🎤 **Talk Opener** | 30-second verbal intro (conference + poster versions) | 演讲开场白（报告版 + 海报版） |
| 📧 **Email Summary** | 100-150 word brief for advisor/collaborators | 邮件简报，给导师/合作者 |

### Trigger Examples / 触发示例

```
"Write a Twitter thread about this paper"
"Help me promote this paper"
"Write a blog post summary"
"帮我写个推文"
"写一篇公众号摘要"
"生成宣传内容"
```

---

## 🎙️ paper-podcast / paper-podcast-zh

**Podcast Script & Audio / 播客脚本与音频**

| | English | 中文 |
|:--|:--|:--|
| Plugin | `paper-podcast` | `paper-podcast-zh` |
| Install | `/plugin install paper-podcast@catvinci-research-skills` | `/plugin install paper-podcast-zh@catvinci-research-skills` |

### What it does / 功能说明

Transforms a research paper into broadcast-ready podcast content. Supports solo narration and dual-host dialog formats, with optional MP3 audio generation via edge-tts MCP.

将论文转化为可直接播出的播客内容，支持单人解说和双人对话，可通过 edge-tts MCP 生成 MP3 音频。

### Script Formats / 脚本格式

| Format | Description | 说明 |
|:--|:--|:--|
| 🎤 **Solo Narration** | Single host, science explainer style | 单人解说，科普风格 |
| 🎭 **Dual-Host Dialog** | Host × Expert, Q&A style, more engaging | 主持人×研究员，问答互动 |

### Length Options / 时长选项

| Length | Script | Duration |
|:--|:--|:--|
| Short / 短版 | 800-1000 words | ~5 min |
| Long / 长版 | 2000-2500 words | ~12 min |

### Audio Generation / 音频生成

Requires [edge-tts MCP](https://github.com/nicekid1/edge-tts-mcp) to be configured. If not available, the skill outputs text scripts only and provides installation instructions.

需要配置 [edge-tts MCP](https://github.com/nicekid1/edge-tts-mcp)。若未安装，仅输出文字脚本并提供安装指引。

| Language | Voice Options |
|:--|:--|
| English | `en-US-GuyNeural` (male), `en-US-JennyNeural` (female) |
| 中文 | `zh-CN-YunxiNeural` (男声), `zh-CN-XiaoxiaoNeural` (女声) |

### Trigger Examples / 触发示例

```
"Turn this paper into a podcast"
"Make a podcast about this paper"
"Generate audio from this paper"
"把这篇论文做成播客"
"生成播客脚本"
"用对话形式讲解这篇论文"
```
