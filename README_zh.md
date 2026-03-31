<div align="center">

# 🏪 Research Skill Marketplace

### Claude 学术研究技能市场

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill%20Plugin-blueviolet?logo=anthropic)](https://claude.ai/code)
[![Made by CatVinci Studio](https://img.shields.io/badge/Made%20by-CatVinci%20Studio-ff69b4?logo=github)](https://github.com/CatVinci-Studio)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/CatVinci-Studio/Research-Skill-Marketplace/pulls)
[![Skills](https://img.shields.io/badge/技能-5-blue)]()

<br/>

> 精选 Claude 学术技能合集，涵盖论文分析、科研效率等方向。
> 支持 Claude Code、Claude.ai 和 Claude Desktop。

<br/>

[English](README.md) · [中文](#-概述) · [安装](#-快速安装) · [使用方法](#-使用方法) · [贡献指南](#-贡献指南)

</div>

---

## 📦 快速安装

### Claude Code

**第一步：** 注册市场：

```bash
/plugin marketplace add CatVinci-Studio/Research-Skill-Marketplace
```

**第二步：** 安装你需要的技能：

```bash
/plugin install paper-analysis-zh@catvinci-research-skills
/plugin install paper-mindmap-zh@catvinci-research-skills
/plugin install paper-review-zh@catvinci-research-skills
/plugin install paper-promo-zh@catvinci-research-skills
/plugin install paper-podcast-zh@catvinci-research-skills
```

也可以交互式安装 — 选择 `Browse and install plugins` → `catvinci-research-skills` → 选择你需要的技能。

### Claude.ai（网页版）/ Claude Desktop

1. 前往 [Releases](https://github.com/CatVinci-Studio/Research-Skill-Marketplace/releases) 页面，下载你需要的 `.zip` 文件（如 `paper-analysis-zh.zip`）
2. **Claude.ai**：进入 [claude.ai](https://claude.ai) → **设置** → **自定义** → **技能** → 点击 **"+"** → **上传技能** → 选择 `.zip` 文件
3. **Claude Desktop**：打开 Claude Desktop → **设置** → **技能** → 上传 `.zip` 文件

> 也可以 clone 仓库后自行打包：
> ```bash
> ./scripts/package-skill.sh plugins/zh/paper-analysis-zh   # 单个技能
> ./scripts/package-skill.sh all                              # 全部技能
> ```

### Claude API

```python
from anthropic import Anthropic
from anthropic.lib import files_from_dir

client = Anthropic()
skill = client.beta.skills.create(
    display_title="论文深度分析",
    files=files_from_dir("plugins/zh/paper-analysis-zh/skills/paper-analysis-zh"),
    betas=["skills-2025-10-02"],
)
```

完整 API 文档参见 [Skills API Guide](https://docs.claude.com/en/api/skills-guide)。

---

## 📖 概述

**Research Skill Marketplace** 是一个面向科研人员、学术工作者和知识工作者的开源 Claude 技能合集。支持 **Claude Code**、**Claude.ai** 和 **Claude Desktop**。每个技能都是独立插件，中英文版本可分别安装。

### 核心特性

- **多平台** — 支持 Claude Code、Claude.ai（网页版）、Claude Desktop 和 Claude API
- **双语支持** — 英文版本另见 [English README](README.md)
- **模块化设计** — 各技能独立运作，按需安装
- **快速扩展** — 内置脚手架工具，秒速创建新技能
- **PDF 即传即用** — 上传论文即可开始处理

---

## 🚀 使用方法

### 前置要求

- 任意 Claude 平台：[Claude Code](https://claude.ai/code)、[Claude.ai](https://claude.ai) 或 [Claude Desktop](https://claude.ai/download)
- （可选）[edge-tts MCP](https://github.com/nicekid1/edge-tts-mcp) 用于播客音频生成（仅 Claude Code / Desktop）

### 第一步：安装技能

参见上方[快速安装](#-快速安装)的各平台说明。安装完成后，技能会自动注册，无需额外配置。

### 第二步：提供论文

你可以通过以下任意方式提供论文：

- **上传 PDF** — 直接将 PDF 文件拖拽或粘贴到 Claude 中
- **粘贴文本** — 复制粘贴论文内容、摘要或 URL
- **提及论文** — 直接提到论文名称或 arXiv ID

### 第三步：触发技能

技能会根据你的意图**自动触发**，用自然语言描述你的需求即可：

| 你说的话 | 触发的技能 |
|:--|:--|
| "帮我深度分析这篇论文" | 📊 `paper-analysis-zh` |
| "生成思维导图" | 🧠 `paper-mindmap-zh` |
| "帮我写审稿意见" | 🔍 `paper-review-zh` |
| "写一条推文宣传这篇论文" | 📢 `paper-promo-zh` |
| "把这篇论文做成播客" | 🎙️ `paper-podcast-zh` |

---

## 🧰 可用技能

> 📚 **[完整技能文档 →](docs/skills.md)** 查看详细输出结构、触发示例和配置说明。
>
> 需要英文版？请参见 [English README](README.md)。

| 技能 | 说明 | 标签 |
|:--|:--|:--|
| 📊 [`paper-analysis-zh`](docs/skills.md#-paper-analysis--paper-analysis-zh) | 论文深度分析：动机、方法设计、实验结果与学术意义的 7 部分完整解读。 | `分析` `深度解读` `学术` |
| 🧠 [`paper-mindmap-zh`](docs/skills.md#-paper-mindmap--paper-mindmap-zh) | 基于 Mermaid 生成论文思维导图，涵盖问题、方法、实验、贡献与局限。可选方法流程图。 | `思维导图` `可视化` `流程图` |
| 🔍 [`paper-review-zh`](docs/skills.md#-paper-review--paper-review-zh) | 顶会风格审稿意见：摘要、优点、弱点、问题、细节建议与总结决定（1-10 评分）。 | `审稿` `评审` `学术` |
| 📢 [`paper-promo-zh`](docs/skills.md#-paper-promo--paper-promo-zh) | 论文宣传内容生成：推文、公众号/博客摘要（500-800字）、演讲开场白、邮件简报。 | `宣传` `公众号` `科普` |
| 🎙️ [`paper-podcast-zh`](docs/skills.md#️-paper-podcast--paper-podcast-zh) | 播客脚本生成：单人解说或双人对话，短版（5分钟）或长版（12分钟），支持 edge-tts 生成 MP3。 | `播客` `音频` `科普` |

---

## 🗂️ 项目结构

```
Research-Skill-Marketplace
├── .claude-plugin/
│   └── marketplace.json              # 市场注册表
├── plugins/
│   ├── en/                           # 🇺🇸 英文版
│   │   ├── paper-analysis/           # 📊 Deep Analysis
│   │   ├── paper-mindmap/            # 🧠 Mindmap
│   │   ├── paper-review/             # 🔍 Peer Review
│   │   ├── paper-promo/              # 📢 Promo Scripts
│   │   └── paper-podcast/            # 🎙️ Podcast
│   └── zh/                           # 🇨🇳 中文版
│       ├── paper-analysis-zh/        # 📊 深度分析
│       ├── paper-mindmap-zh/         # 🧠 思维导图
│       ├── paper-review-zh/          # 🔍 审稿意见
│       ├── paper-promo-zh/           # 📢 宣传推广
│       └── paper-podcast-zh/         # 🎙️ 播客音频
│
│   # 每个插件结构如下：
│   # <plugin-name>/
│   # ├── .claude-plugin/
│   # │   └── plugin.json             # 插件元数据
│   # └── skills/
│   #     └── <skill-name>/
│   #         ├── SKILL.md            # 技能指令
│   #         └── shared/
│   #             └── paper_core.md   # 论文提取 schema
├── docs/
│   └── skills.md                     # 📚 完整技能目录
└── scripts/
    ├── new-skill.sh                  # 脚手架生成器
    └── package-skill.sh              # ZIP 打包工具（用于 Claude.ai / Desktop）
```

---

## 🆕 添加新技能

使用内置脚手架脚本创建新技能：

```bash
./scripts/new-skill.sh <skill-name> "<description>"
```

**示例：**

```bash
./scripts/new-skill.sh rebuttal-craft "Craft rebuttal letters for paper reviews"
```

这将会：
- 创建包含中英文技能模板的插件目录
- 生成 `plugin.json` 元数据文件
- 自动在 `marketplace.json` 中注册新技能

然后用你的实际技能指令替换生成的 `SKILL.md` 文件即可。

---

## 🤝 贡献指南

欢迎贡献！以下是参与方式：

1. **Fork** 此仓库
2. **创建** 功能分支
3. **构建** 你的技能（使用脚手架脚本）
4. **测试** 中英文版本
5. **提交** Pull Request

---

## 📜 许可证

本项目基于 **MIT 许可证** 开源。

---

<div align="center">

**Made with ❤️ by [CatVinci Studio](https://github.com/CatVinci-Studio)**

_觉得有用就点个 Star 吧！_ ⭐

</div>
