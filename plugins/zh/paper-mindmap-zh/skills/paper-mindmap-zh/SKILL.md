---
name: paper-mindmap-zh
description: "论文思维导图生成工具。每当用户上传论文并要求生成"思维导图"、"脑图"、"可视化"、"画个图"、"论文结构图"、"流程图"时触发。也包括用户说"帮我画一下这篇论文的结构"、"用导图展示一下"、"visualize this paper"等场景。"
---

# Paper Mindmap — 论文思维导图生成工具

> **工具适配说明**：本 Skill 中"读取文件"操作在不同环境下使用不同工具：
> - **Claude Desktop**：使用 `view` 工具，路径前缀为 `/mnt/skills/user/paper-mindmap-zh/`
> - **Claude Code**：使用 `Read` 工具，路径前缀为 `${CLAUDE_SKILL_DIR}/`
>
> 请根据当前运行环境自动选择正确的工具和路径。下文统一以 `${CLAUDE_SKILL_DIR}/` 表示文件路径。

## 第一步：前置检查

检查用户是否提供了论文内容：

- ✅ 上传了 PDF / 粘贴了文本 / 提供了摘要 → 继续
- ❌ 未提供 → 回复："请上传论文 PDF 或粘贴论文内容，我来帮你生成思维导图。"

---

## 第二步：理解论文

使用 `Read` 工具读取 `${CLAUDE_SKILL_DIR}/shared/paper_core.md`，按照其中的提取框架在内部构建 `PAPER_CORE`。

这一步**静默完成，不向用户展示提取过程**。

**字段缺失处理规则**：
- `title` 缺失 → 用"未知标题"代替
- `year` 缺失 → 省略年份括号
- `one_liner` 缺失 → 用一句自行概括的话代替，不留空
- 其他字段缺失 → 填 `null`，不捏造内容

---

## 第三步：生成思维导图

**默认生成思维导图**，除非用户明确要求流程图。

直接输出 Mermaid 思维导图代码块：

````mermaid
mindmap
  root((**[论文简称]**))
    **问题**
      [现有方法痛点1]
      [现有方法痛点2]
    **方法**
      [核心模块1]
        [子组件]
      [核心模块2]
    **实验**
      [数据集名称]
      [关键发现 + 具体数字]
    **贡献**
      [创新点1]
      [创新点2]
    **局限**
      [局限性1]
````

生成后询问："还需要一张**方法流程图**吗？"

---

## 第四步（可选）：方法流程图

如果用户需要，额外输出 Mermaid 流程图代码块：

````mermaid
flowchart TD
    Input["📥 输入\n[输入数据类型]"]

    subgraph Method["[论文方法名称]"]
        Step1["[步骤1名称]\n[一句话描述]"]
        Step2["[步骤2名称]\n[一句话描述]"]
        Step3["[步骤3名称]\n[一句话描述]"]
    end

    Output["📤 输出\n[输出结果]"]
    Result["📊 关键指标\n[PAPER_CORE.result 中的关键数字]"]

    Input --> Step1 --> Step2 --> Step3 --> Output --> Result

    style Method fill:#e8f4f8,stroke:#2196F3
    style Result fill:#e8f5e9,stroke:#4CAF50
````

根据 `PAPER_CORE.method` 中的实际步骤调整节点数量，使用论文中的真实模块名称。

---

## 质量要求

- 所有节点文字必须来自原文，不得编造模块
- 数字来自 `PAPER_CORE.result`，不得估算
- 思维导图叶节点控制在10个字以内
- 输出标准 Mermaid 代码块，用户也可复制到 mermaid.live 进一步编辑
- 完成后询问："还需要做其他的吗？我还可以生成深度分析、审稿意见、宣传脚本或播客。"
