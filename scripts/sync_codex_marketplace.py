#!/usr/bin/env python3
"""Generate Codex-compatible plugin manifests from the existing Claude marketplace."""

from __future__ import annotations

import json
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[1]
CLAUDE_MARKETPLACE = REPO_ROOT / ".claude-plugin" / "marketplace.json"
CODEX_MARKETPLACE = REPO_ROOT / ".agents" / "plugins" / "marketplace.json"
REPO_URL = "https://github.com/CatVinci-Studio/Research-Skill-Marketplace"
DEVELOPER_NAME = "CatVinci Studio"


DEFAULT_PROMPTS = {
    "paper-analysis": [
        "Analyze this paper in depth.",
        "Explain this paper's method and experiments.",
        "Summarize this paper for a researcher.",
    ],
    "paper-analysis-zh": [
        "深度分析这篇论文。",
        "详细解释这篇论文的方法和实验。",
        "用研究者视角解读这篇论文。",
    ],
    "paper-mindmap": [
        "Build a mindmap for this paper.",
        "Turn this paper into a Mermaid diagram.",
        "Map the paper's structure and contributions.",
    ],
    "paper-mindmap-zh": [
        "为这篇论文生成思维导图。",
        "把这篇论文整理成 Mermaid 图。",
        "梳理论文结构、贡献和局限。",
    ],
    "paper-review": [
        "Write a peer review for this paper.",
        "Review this paper like a conference reviewer.",
        "List strengths, weaknesses, and questions.",
    ],
    "paper-review-zh": [
        "按顶会风格评审这篇论文。",
        "给这篇论文写审稿意见。",
        "总结优点、缺点和问题。",
    ],
    "paper-promo": [
        "Turn this paper into a social post.",
        "Write a blog summary for this paper.",
        "Draft a talk opener for this paper.",
    ],
    "paper-promo-zh": [
        "把这篇论文写成宣传文案。",
        "为这篇论文写公众号摘要。",
        "生成这篇论文的演讲开场白。",
    ],
    "paper-podcast": [
        "Turn this paper into a podcast script.",
        "Generate a short podcast episode from this paper.",
        "Write a two-host discussion for this paper.",
    ],
    "paper-podcast-zh": [
        "把这篇论文改成播客脚本。",
        "生成这篇论文的双人对话播客。",
        "把论文内容写成 5 分钟解说稿。",
    ],
    "rebuttal-write": [
        "Help me write a rebuttal.",
        "Draft point-by-point rebuttal responses.",
        "Plan a rebuttal strategy for these reviews.",
    ],
    "rebuttal-write-zh": [
        "帮我写 rebuttal。",
        "逐条起草审稿回复。",
        "制定 rebuttal 策略和实验计划。",
    ],
    "rebuttal-review": [
        "Audit this rebuttal draft.",
        "Find weak arguments in this rebuttal.",
        "Prioritize revisions for this rebuttal.",
    ],
    "rebuttal-review-zh": [
        "审核这份 rebuttal 草稿。",
        "找出这份回复中的薄弱点。",
        "给这份 rebuttal 排修改优先级。",
    ],
}


def display_name(plugin_name: str) -> str:
    parts = plugin_name.split("-")
    if parts[-1] == "zh":
        base = " ".join(part.capitalize() for part in parts[:-1])
        return f"{base} (ZH)"
    return " ".join(part.capitalize() for part in parts)


def load_json(path: Path) -> dict:
    return json.loads(path.read_text())


def write_json(path: Path, data: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n")


def build_codex_plugin(plugin_root: Path, entry: dict) -> dict:
    claude_manifest = load_json(plugin_root / ".claude-plugin" / "plugin.json")
    plugin_name = claude_manifest["name"]
    description = entry["description"]

    return {
        "name": plugin_name,
        "version": claude_manifest.get("version", "0.1.0"),
        "description": description,
        "author": {
            "name": claude_manifest.get("author", {}).get("name", DEVELOPER_NAME),
            "url": "https://github.com/CatVinci-Studio",
        },
        "homepage": REPO_URL,
        "repository": REPO_URL,
        "license": claude_manifest.get("license", "MIT"),
        "keywords": claude_manifest.get("keywords", []),
        "skills": "./skills/",
        "interface": {
            "displayName": display_name(plugin_name),
            "shortDescription": description,
            "longDescription": (
                f"{description} This Codex manifest is generated from the existing "
                "Claude plugin definition so the same plugin folder can be used in Codex."
            ),
            "developerName": DEVELOPER_NAME,
            "category": "Research",
            "capabilities": ["Interactive", "Write"],
            "websiteURL": REPO_URL,
            "defaultPrompt": DEFAULT_PROMPTS.get(plugin_name, [description[:128]]),
            "brandColor": "#2563EB",
        },
    }


def main() -> None:
    claude_marketplace = load_json(CLAUDE_MARKETPLACE)
    codex_plugins = []

    for entry in claude_marketplace["plugins"]:
        source_path = entry["source"].replace("./", "")
        plugin_root = REPO_ROOT / source_path
        codex_manifest = build_codex_plugin(plugin_root, entry)
        write_json(plugin_root / ".codex-plugin" / "plugin.json", codex_manifest)

        codex_plugins.append(
            {
                "name": codex_manifest["name"],
                "source": {
                    "source": "local",
                    "path": f"./{source_path}",
                },
                "policy": {
                    "installation": "AVAILABLE",
                    "authentication": "ON_INSTALL",
                },
                "category": "Research",
            }
        )

    codex_marketplace = {
        "name": claude_marketplace["name"],
        "interface": {
            "displayName": "CatVinci Research Skills for Codex",
        },
        "plugins": codex_plugins,
    }
    write_json(CODEX_MARKETPLACE, codex_marketplace)


if __name__ == "__main__":
    main()
