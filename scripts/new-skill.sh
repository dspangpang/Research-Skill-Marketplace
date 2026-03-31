#!/bin/bash
# Usage: ./scripts/new-skill.sh <skill-name> "<description>"
# Example: ./scripts/new-skill.sh rebuttal-craft "Craft rebuttal letters for paper reviews"
#
# Creates:
#   plugins/<skill-name>/
#   ├── .claude-plugin/plugin.json
#   └── skills/
#       ├── <skill-name>/
#       │   ├── SKILL.md          (English placeholder)
#       │   ├── shared/
#       │   └── modules/
#       └── <skill-name>-zh/
#           ├── SKILL.md          (中文 placeholder)
#           ├── shared/
#           └── modules/

set -e

SKILL_NAME="$1"
SKILL_DESC="${2:-TODO: Add description}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PLUGIN_DIR="$ROOT/plugins/$SKILL_NAME"

if [ -z "$SKILL_NAME" ]; then
  echo "Usage: $0 <skill-name> [description]"
  exit 1
fi

if [ -d "$PLUGIN_DIR" ]; then
  echo "Error: Plugin '$SKILL_NAME' already exists at $PLUGIN_DIR"
  exit 1
fi

# Create directory structure
mkdir -p "$PLUGIN_DIR/.claude-plugin"
mkdir -p "$PLUGIN_DIR/skills/$SKILL_NAME/shared"
mkdir -p "$PLUGIN_DIR/skills/$SKILL_NAME/modules"
mkdir -p "$PLUGIN_DIR/skills/${SKILL_NAME}-zh/shared"
mkdir -p "$PLUGIN_DIR/skills/${SKILL_NAME}-zh/modules"

# plugin.json
cat > "$PLUGIN_DIR/.claude-plugin/plugin.json" <<EOF
{
  "name": "$SKILL_NAME",
  "description": "$SKILL_DESC",
  "version": "0.1.0",
  "author": {
    "name": "CatVinci Studio"
  },
  "license": "MIT",
  "keywords": []
}
EOF

# English SKILL.md
cat > "$PLUGIN_DIR/skills/$SKILL_NAME/SKILL.md" <<EOF
---
name: $SKILL_NAME
description: "TODO: Describe when to trigger this skill and what it does."
---

# $SKILL_NAME

TODO: Add skill instructions here.
EOF

# Chinese SKILL.md
cat > "$PLUGIN_DIR/skills/${SKILL_NAME}-zh/SKILL.md" <<EOF
---
name: ${SKILL_NAME}-zh
description: "TODO: 描述何时触发此技能及其功能。"
---

# $SKILL_NAME (中文版)

TODO: 在此添加技能指令。
EOF

# Register in marketplace.json
MARKETPLACE="$ROOT/.claude-plugin/marketplace.json"
python3 -c "
import json
with open('$MARKETPLACE') as f:
    data = json.load(f)
data['plugins'].append({
    'name': '$SKILL_NAME',
    'description': '$SKILL_DESC',
    'source': './$SKILL_NAME'
})
with open('$MARKETPLACE', 'w') as f:
    json.dump(data, f, indent=2, ensure_ascii=False)
    f.write('\n')
"

echo "✅ Created plugin: $PLUGIN_DIR"
echo ""
echo "  plugins/$SKILL_NAME/"
echo "  ├── .claude-plugin/plugin.json"
echo "  └── skills/"
echo "      ├── $SKILL_NAME/SKILL.md         (English)"
echo "      └── ${SKILL_NAME}-zh/SKILL.md    (中文)"
echo ""
echo "Registered in marketplace.json"
echo "Next: replace SKILL.md files with your actual skill content."
