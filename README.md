<div align="center">

# 🏪 Research Skill Marketplace

### AI-Powered Research Skills for Claude

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill%20Plugin-blueviolet?logo=anthropic)](https://claude.ai/code)
[![Made by CatVinci Studio](https://img.shields.io/badge/Made%20by-CatVinci%20Studio-ff69b4?logo=github)](https://github.com/CatVinci-Studio)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/CatVinci-Studio/Research-Skill-Marketplace/pulls)
[![Skills](https://img.shields.io/badge/Skills-10-blue)]()

<br/>

> A curated marketplace of Claude skills for academic research, paper analysis, and scientific productivity.
> Works with Claude Code, Claude.ai, and Claude Desktop.

<br/>

[English](#-overview) · [中文](README_zh.md) · [Install](#-quick-install) · [Usage](#-usage) · [Contributing](#-contributing)

</div>

---

## 📦 Quick Install

### Claude Code

**Step 1:** Register the marketplace:

```bash
/plugin marketplace add CatVinci-Studio/Research-Skill-Marketplace
```

**Step 2:** Install the skills you need:

```bash
# English skills
/plugin install paper-analysis@catvinci-research-skills
/plugin install paper-mindmap@catvinci-research-skills
/plugin install paper-review@catvinci-research-skills
/plugin install paper-promo@catvinci-research-skills
/plugin install paper-podcast@catvinci-research-skills

# 中文 skills
/plugin install paper-analysis-zh@catvinci-research-skills
/plugin install paper-mindmap-zh@catvinci-research-skills
/plugin install paper-review-zh@catvinci-research-skills
/plugin install paper-promo-zh@catvinci-research-skills
/plugin install paper-podcast-zh@catvinci-research-skills
```

Or browse and install interactively — select `Browse and install plugins` → `catvinci-research-skills` → pick the skills you want.

### Claude.ai (Web) / Claude Desktop

1. Go to the [Releases](https://github.com/CatVinci-Studio/Research-Skill-Marketplace/releases) page and download the `.zip` file for the skill you want (e.g., `paper-analysis.zip`)
2. **Claude.ai**: Go to [claude.ai](https://claude.ai) → **Settings** → **Customize** → **Skills** → click **"+"** → **Upload a skill** → select the `.zip`
3. **Claude Desktop**: Open Claude Desktop → **Settings** → **Skills** → upload the `.zip`

> You can also clone the repo and package skills yourself:
> ```bash
> ./scripts/package-skill.sh plugins/en/paper-analysis   # single skill
> ./scripts/package-skill.sh all                          # all skills
> ```

### Claude API

```python
from anthropic import Anthropic
from anthropic.lib import files_from_dir

client = Anthropic()
skill = client.beta.skills.create(
    display_title="Paper Analysis",
    files=files_from_dir("plugins/en/paper-analysis/skills/paper-analysis"),
    betas=["skills-2025-10-02"],
)
```

See the [Skills API Guide](https://docs.claude.com/en/api/skills-guide) for full API documentation.

---

## 📖 Overview

**Research Skill Marketplace** is an open-source collection of Claude skills built for researchers, academics, and knowledge workers. Compatible with **Claude Code**, **Claude.ai**, and **Claude Desktop**. Each skill is a fully independent plugin — English and Chinese versions are separate and can be installed individually.

### Key Features

- **Multi-Platform** — Works with Claude Code, Claude.ai (web), Claude Desktop, and Claude API
- **Bilingual** — Every skill has independent English and Chinese versions
- **Modular** — Each skill is self-contained; install only what you need
- **Extensible** — Scaffold new skills in seconds with the built-in generator
- **PDF-Ready** — Upload a paper and start working instantly

---

## 🚀 Usage

### Prerequisites

- Any Claude platform: [Claude Code](https://claude.ai/code), [Claude.ai](https://claude.ai), or [Claude Desktop](https://claude.ai/download)
- (Optional) [edge-tts MCP](https://github.com/nicekid1/edge-tts-mcp) for podcast audio generation (Claude Code / Desktop only)

### Step 1: Install Skills

See [Quick Install](#-quick-install) above for platform-specific instructions. After installation, skills are automatically registered and ready to use.

### Step 2: Provide a Paper

You can provide your paper in any of the following ways:

- **Upload a PDF** — Drag and drop or paste a PDF file directly into Claude Code
- **Paste text** — Copy and paste the paper content, abstract, or URL
- **Mention a paper** — Simply refer to a paper by name or arXiv ID

### Step 3: Trigger a Skill

Skills are triggered **automatically** based on your intent. Just describe what you want in natural language:

| What you say | Skill triggered |
|:--|:--|
| "Analyze this paper in detail" | 📊 `paper-analysis` |
| "Generate a mindmap for this paper" | 🧠 `paper-mindmap` |
| "Write a peer review for this paper" | 🔍 `paper-review` |
| "Write a Twitter thread about this paper" | 📢 `paper-promo` |
| "Turn this paper into a podcast" | 🎙️ `paper-podcast` |
| "帮我深度分析这篇论文" | 📊 `paper-analysis-zh` |
| "生成思维导图" | 🧠 `paper-mindmap-zh` |
| "帮我写审稿意见" | 🔍 `paper-review-zh` |
| "写一条推文宣传这篇论文" | 📢 `paper-promo-zh` |
| "把这篇论文做成播客" | 🎙️ `paper-podcast-zh` |

---

## 🧰 Available Skills

> 📚 **[Full skill documentation →](docs/skills.md)** for detailed output structures, trigger examples, and configuration options.

### 🇺🇸 English

| Skill | Description | Tags |
|:--|:--|:--|
| 📊 [`paper-analysis`](docs/skills.md#-paper-analysis--paper-analysis-zh) | Deep academic analysis: 7-section report covering motivation, method design, comparison with prior work, experiments, and applicability. | `analysis` `deep-dive` `academic` |
| 🧠 [`paper-mindmap`](docs/skills.md#-paper-mindmap--paper-mindmap-zh) | Generate Mermaid mindmaps with branches for Problem, Method, Experiments, Contributions, and Limitations. Optional method pipeline flowchart. | `mindmap` `mermaid` `flowchart` |
| 🔍 [`paper-review`](docs/skills.md#-paper-review--paper-review-zh) | Top-venue style peer review: Summary, Strengths, Weaknesses, Questions, Minor Comments, and Decision (1-10 score). | `review` `peer-review` `referee` |
| 📢 [`paper-promo`](docs/skills.md#-paper-promo--paper-promo-zh) | Promotional content generator: Twitter/X thread, blog post (500-800 words), academic talk opener, or email summary. | `promo` `social-media` `blog` |
| 🎙️ [`paper-podcast`](docs/skills.md#️-paper-podcast--paper-podcast-zh) | Podcast script generator: solo narration or dual-host dialog, short (5 min) or long (12 min), with optional MP3 audio via edge-tts MCP. | `podcast` `audio` `tts` |

### 🇨🇳 中文

| 技能 | 说明 | 标签 |
|:--|:--|:--|
| 📊 [`paper-analysis-zh`](docs/skills.md#-paper-analysis--paper-analysis-zh) | 论文深度分析：动机、方法设计、实验结果与学术意义的 7 部分完整解读。 | `分析` `深度解读` `学术` |
| 🧠 [`paper-mindmap-zh`](docs/skills.md#-paper-mindmap--paper-mindmap-zh) | 基于 Mermaid 生成论文思维导图，涵盖问题、方法、实验、贡献与局限。可选方法流程图。 | `思维导图` `可视化` `流程图` |
| 🔍 [`paper-review-zh`](docs/skills.md#-paper-review--paper-review-zh) | 顶会风格审稿意见：摘要、优点、弱点、问题、细节建议与总结决定（1-10 评分）。 | `审稿` `评审` `学术` |
| 📢 [`paper-promo-zh`](docs/skills.md#-paper-promo--paper-promo-zh) | 论文宣传内容生成：推文、公众号/博客摘要（500-800字）、演讲开场白、邮件简报。 | `宣传` `公众号` `科普` |
| 🎙️ [`paper-podcast-zh`](docs/skills.md#️-paper-podcast--paper-podcast-zh) | 播客脚本生成：单人解说或双人对话，短版（5分钟）或长版（12分钟），支持 edge-tts 生成 MP3。 | `播客` `音频` `科普` |

---

## 🗂️ Project Structure

```
Research-Skill-Marketplace
├── .claude-plugin/
│   └── marketplace.json              # Marketplace registry
├── plugins/
│   ├── en/                           # 🇺🇸 English versions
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
│   # Each plugin follows this structure:
│   # <plugin-name>/
│   # ├── .claude-plugin/
│   # │   └── plugin.json             # Plugin metadata
│   # └── skills/
│   #     └── <skill-name>/
│   #         ├── SKILL.md            # Skill instructions
│   #         └── shared/
│   #             └── paper_core.md   # Paper extraction schema
├── docs/
│   └── skills.md                     # 📚 Full skill catalog
└── scripts/
    ├── new-skill.sh                  # Scaffold generator
    └── package-skill.sh              # ZIP packager for Claude.ai / Desktop
```

---

## 🆕 Add a New Skill

Use the built-in scaffold script to create a new skill:

```bash
./scripts/new-skill.sh <skill-name> "<description>"
```

**Example:**

```bash
./scripts/new-skill.sh rebuttal-craft "Craft rebuttal letters for paper reviews"
```

This will:
- Create the plugin directory with English & Chinese skill templates
- Generate `plugin.json` with metadata
- Auto-register the new skill in `marketplace.json`

Then replace the generated `SKILL.md` files with your actual skill instructions.

---

## 🤝 Contributing

We welcome contributions! Here's how you can help:

1. **Fork** this repository
2. **Create** a feature branch
3. **Build** your skill using the scaffold script
4. **Test** both English & Chinese versions
5. **Submit** a Pull Request

---

## 📜 License

This project is licensed under the **MIT License**.

---

<div align="center">

**Made with ❤️ by [CatVinci Studio](https://github.com/CatVinci-Studio)**

_Star this repo if you find it useful!_ ⭐

</div>
