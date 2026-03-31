<div align="center">

# 🏪 Research Skill Marketplace

### Claude Code 学术研究技能市场

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill%20Plugin-blueviolet?logo=anthropic)](https://claude.ai/code)
[![Made by CatVinci Studio](https://img.shields.io/badge/Made%20by-CatVinci%20Studio-ff69b4?logo=github)](https://github.com/CatVinci-Studio)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/CatVinci-Studio/Research-Skill-Marketplace/pulls)
[![Skills](https://img.shields.io/badge/Skills-1-blue)]()

<br/>

> 精选 Claude Code 学术技能合集，涵盖论文分析、科研效率等方向。

<br/>

[English](README.md) · [中文](#-概述) · [安装](#-快速安装) · [使用方法](#-使用方法) · [贡献指南](#-贡献指南)

</div>

---

## 📦 快速安装

```bash
/install github:CatVinci-Studio/Research-Skill-Marketplace
```

> 在 Claude Code 中运行此命令即可安装所有可用技能。

---

## 📖 概述

**Research Skill Marketplace** 是一个面向科研人员、学术工作者和知识工作者的开源 Claude Code 技能合集。每个技能都是独立插件，原生支持中英双语。

### 核心特性

- **即装即用** — 安装后在 Claude Code 中直接使用
- **中英双语** — 每个技能都有英文版和中文版
- **模块化设计** — 各技能独立运作，按需安装
- **快速扩展** — 内置脚手架工具，秒速创建新技能
- **PDF 即传即用** — 上传论文即可开始处理

---

## 🚀 使用方法

### 前置要求

- 已安装并运行 [Claude Code](https://claude.ai/code)
- （可选）配置 [edge-tts MCP 服务](https://github.com/nicekid1/edge-tts-mcp)以支持播客音频生成

### 第一步：安装插件

在 Claude Code 中运行以下命令：

```bash
/install github:CatVinci-Studio/Research-Skill-Marketplace
```

安装完成后，技能会自动注册，无需额外配置即可使用。

### 第二步：提供论文

你可以通过以下任意方式提供论文：

- **上传 PDF** — 直接将 PDF 文件拖拽或粘贴到 Claude Code 中
- **粘贴文本** — 复制粘贴论文内容、摘要或 URL
- **提及论文** — 直接提到论文名称或 arXiv ID

### 第三步：触发技能

技能会根据你的意图**自动触发**，用自然语言描述你的需求即可：

| 你说的话 | 触发的技能 |
|:--|:--|
| "帮我读一下这篇论文" | 📄 `paper-glance`（全功能菜单） |
| "深度分析这篇论文" | 📊 `paper-analysis` |
| "生成这篇论文的思维导图" | 🧠 `paper-mindmap` |
| "帮我写审稿意见" | 🔍 `paper-review` |
| "写一条关于这篇论文的推文" | 📢 `paper-promo` |
| "把这篇论文做成播客" | 🎙️ `paper-podcast` |

你也可以触发 `paper-glance` 来获取一个交互式菜单，查看所有可用功能。

### 第四步：交互式菜单（paper-glance）

当 `paper-glance` 被触发时，你会看到一个交互式菜单：

```
请选择你想对这篇论文进行的操作：

  1. 📊 深度分析     — 完整学术解读
  2. 🧠 思维导图     — 基于 Mermaid 的可视化摘要
  3. 🔍 审稿意见     — 结构化同行评审
  4. 📢 宣传脚本     — 推文、博客、邮件
  5. 🎙️ 播客音频     — 脚本 + 可选 MP3
  0. 🌟 以上全部

请输入选项 (0-5)：
```

选择编号运行对应模块，或选择 `0` 按顺序运行全部。

### 语言切换

- 技能会自动检测你的语言偏好
- 英文输入触发英文输出；中文输入触发中文输出
- 两个语言版本共享同一核心提取流程，确保质量一致

---

## 🧰 可用技能

<table>
<tr>
<th>技能</th>
<th>描述</th>
<th>标签</th>
</tr>
<tr>
<td>

### 📄 `paper-glance`

</td>
<td>

论文全能处理工具：深度分析、思维导图、审稿意见、宣传脚本和播客音频，一应俱全。

</td>
<td>

`分析` `思维导图` `审稿` `宣传` `播客` `论文` `学术`

</td>
</tr>
</table>

### 功能详解

| # | 功能 | 说明 |
|:-:|:--|:--|
| 1 | 📊 **深度分析** | 7 段式学术报告，涵盖研究动机、方法设计、与先前工作对比、实验分析和应用前景 |
| 2 | 🧠 **思维导图** | 基于 Mermaid 的思维导图，包含问题、方法、实验、贡献、局限性等分支，可选生成方法流程图 |
| 3 | 🔍 **审稿意见** | 顶会风格同行评审：摘要、优点、缺点、问题、细节建议、评分决定（1-10 分制） |
| 4 | 📢 **宣传脚本** | 可选格式：Twitter/X 推文（3-5 条）、博客文章（500-800 字）、学术报告开场白、邮件摘要 |
| 5 | 🎙️ **播客音频** | 单人叙述或双主持人对话。短版（5 分钟）或长版（12 分钟）。可通过 edge-tts MCP 生成 MP3 |

---

## 🗂️ 项目结构

```
Research-Skill-Marketplace
├── .claude-plugin/
│   └── marketplace.json              # 市场注册表
├── plugins/
│   └── <skill-name>/                 # 每个技能 = 一个插件
│       ├── .claude-plugin/
│       │   └── plugin.json           # 插件元数据
│       └── skills/
│           ├── <skill-name>/         # 英文版
│           │   ├── SKILL.md          # 技能入口与触发规则
│           │   ├── shared/           # 共享资源 (paper_core.md)
│           │   └── modules/          # 功能模块 (01_analysis.md 等)
│           └── <skill-name>-zh/      # 中文版
│               ├── SKILL.md
│               ├── shared/
│               └── modules/
└── scripts/
    └── new-skill.sh                  # 脚手架生成器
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
