---
name: rebuttal-write-zh
description: "学术会议 rebuttal 撰写助手，从头写 rebuttal。当用户提到\"帮我写rebuttal\"、\"从头写rebuttal\"、\"收到审稿意见了\"、\"审稿回复\"、\"reviewer response\"、\"author response\"、\"回复审稿人\"、\"审稿意见\"、\"reviewer comments\"、\"paper revision\"、\"review回复\"、\"怎么回审稿人\"、\"审稿人说\"、\"reviewer说\"、\"AC feedback\"、\"meta-review\"、\"reviewer 给了 reject/borderline\"、\"论文被拒怎么办\"、\"帮我看看审稿意见\"时触发。注意：如果用户提供了已有 rebuttal 草稿并要求检查/改进，应使用 rebuttal-review-zh 技能。"
---

# Rebuttal Write — 学术会议 Rebuttal 撰写助手

> **工具适配说明**：本 Skill 中"读取文件"操作在不同环境下使用不同工具：
> - **Claude Desktop**：使用 `view` 工具，路径前缀为 `/mnt/skills/user/rebuttal-write-zh/`
> - **Claude Code**：使用 `Read` 工具，路径前缀为 `${CLAUDE_SKILL_DIR}/`
>
> 请根据当前运行环境自动选择正确的工具和路径。下文统一以 `${CLAUDE_SKILL_DIR}/` 表示文件路径。

## 核心原则

**基于论文事实、尊重审稿人、解决问题为先。**

---

## Step 0：读取共享规则

使用 `Read` 工具读取 `${CLAUDE_SKILL_DIR}/shared/rebuttal_core.md`，加载论文理解框架、审稿意见分析框架、撰写规则与格式规范。

此步骤**静默完成，不向用户展示**。

---

## 第一步：引导与材料收集

**首先检查用户是否已经在消息中提供了论文和审稿意见**。根据情况走不同分支：

### 分支 A：用户已提供全部或部分材料

先清点手头有什么，然后告诉用户还缺什么。例如：

> 📎 **已收到：**
> - ✅ 论文 PDF
> - ✅ Reviewer 1 意见
> - ✅ Reviewer 2 意见
> - ❌ 还缺 Reviewer 3 的意见（如果有的话）
>
> **可选材料**（能帮助我写出更好的回复）：
> - 📏 会议的 rebuttal 格式要求（字数限制、模板等）
> - 📋 Meta-review / AC 的反馈
>
> 如果没有其他补充，我就直接开始了？

如果必需材料已齐全且用户没有补充，直接进入第二步。

### 分支 B：用户只是表达了意图，还没提供材料

**主动展示完整的材料清单**：

> 好的，我来帮你准备 rebuttal！请提供以下材料：
>
> **📌 必需材料：**
>
> | # | 材料 | 格式说明 |
> |---|------|---------|
> | 1 | **论文 PDF** | 用于理解论文内容和精确引用 |
> | 2 | **审稿意见** | 每位 reviewer 单独一个文件最佳；也可以直接粘贴文本、或上传截图 |
>
> **📎 可选但推荐（有则更好）：**
>
> | # | 材料 | 作用 |
> |---|------|------|
> | 3 | **会议格式要求** | 字数限制、rebuttal 模板等，帮助我控制篇幅和格式 |
> | 4 | **Meta-review / AC 反馈** | AC 的意见通常是最终决策关键，有的话我会优先处理 |
> | 5 | **补充实验结果** | 如果你已经跑了一些补充实验，可以一起提供 |
>
> 准备好了就发给我吧！

### 材料齐备判断

进入第二步的最低要求：
- ✅ 论文 PDF — **必须有**
- ✅ 至少一位 reviewer 的审稿意见 — **必须有**

其他材料缺失不阻塞流程。

---

## 第二步：深度理解论文

按照 `rebuttal_core.md` 中的论文理解框架通读论文 PDF，构建 `PAPER_UNDERSTANDING`。

完成后向用户输出简短确认：

> 📄 **已读取论文：**《[title]》
> 
> **核心贡献：** [1-2 句话总结]
> 
> 正在分析 reviewer 意见...

---

## 第三步：分析审稿意见

按照 `rebuttal_core.md` 中的审稿意见分析框架，逐一分析每位 reviewer 的意见，构建 `REVIEWER_ANALYSIS`。

---

## 第四步：制定回复策略

根据第三步的分析结果，综合考虑：
- 各 reviewer 的态度和评分（优先争取 borderline reviewer）
- 问题的严重程度和交叉重叠（多人提到的问题优先处理）
- 哪些能用现有数据回答、哪些需要补充实验

为用户呈现回复策略概览：

> **📋 Rebuttal 策略概览**
> 
> | Reviewer | 态度 | 关键问题数 | 需补实验 | 策略 |
> |----------|------|-----------|---------|------|
> | R1       | 正面 | 2 major   | 1       | 澄清 + 补实验 |
> | R2       | 负面 | 3 major   | 2       | 重点说服 + 大幅补充 |
> | R3       | 中立 | 1 major   | 0       | 精准回答 |
> 
> **需补充实验列表：**
> 1. [实验描述]（对应 R1-C2, R2-C1）
> 2. [实验描述]（对应 R2-C3）
> 
> 是否按此策略撰写？需要调整优先级吗？

等待用户确认或调整后进入撰写阶段。

---

## 第五步：撰写 Rebuttal

按照 `rebuttal_core.md` 中的撰写规则和格式规范撰写。每位 reviewer 的回复使用以下模板：

```markdown
Dear Reviewer [X],

Thank you so much for the constructive feedback. We sincerely appreciate your valuable suggestions and questions. The following are our responses.

**W1: [用自己的话概括问题]**

[感谢语，针对具体问题定制]
[回复正文——先从方法论/逻辑角度阐明立场，再辅以关键定量数据佐证]

[如有实验结果，用表格呈现：]

|Method|Metric A|Metric B|Metric C|
|-|-|-|-|
|**Ours**|**92.3**|**0.891**|45|
|Baseline A|89.1|0.862|52|

[修改承诺要具体：] We will [具体修改内容] in [具体位置].

**W2: [问题概括]**

[回复正文]
```

**注意：** 当同一 reviewer 的多个 concern 属于同一主题时，可合并为子项（W1.1, W1.2）。

---

## 第六步：整理补充实验清单

如果有需要补充的实验，在所有 reviewer 回复撰写完成后，单独汇总一份实验清单交给用户，包含：
- 每个实验的来源（对应哪个 reviewer 的哪个 concern）
- 最小实验设计
- 预期验证目标

---

## 完成后提示

撰写完成后询问："还需要做其他的吗？我还可以帮你审核修改后的 rebuttal 草稿。"
