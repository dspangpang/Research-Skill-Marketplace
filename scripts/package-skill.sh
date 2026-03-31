#!/bin/bash
# Usage: ./scripts/package-skill.sh <skill-path>
# Example: ./scripts/package-skill.sh plugins/en/paper-analysis
#          ./scripts/package-skill.sh plugins/zh/paper-review-zh
#          ./scripts/package-skill.sh all          # Package all skills
#
# Creates a .zip file in dist/ ready for upload to Claude.ai or Claude Desktop.

set -e

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIST_DIR="$ROOT/dist"
mkdir -p "$DIST_DIR"

package_one() {
  local skill_path="$1"
  local skill_dir="$ROOT/$skill_path"

  if [ ! -d "$skill_dir" ]; then
    echo "Error: Directory '$skill_dir' not found."
    exit 1
  fi

  # Find the skill name from plugin.json or directory name
  local dir_name
  dir_name=$(basename "$skill_path")

  # Find the SKILL.md to get the actual skill folder
  local skill_md
  skill_md=$(find "$skill_dir/skills" -name "SKILL.md" -maxdepth 2 2>/dev/null | head -1)

  if [ -z "$skill_md" ]; then
    echo "Error: No SKILL.md found in '$skill_dir/skills/'."
    exit 1
  fi

  local skill_folder
  skill_folder=$(dirname "$skill_md")
  local skill_name
  skill_name=$(basename "$skill_folder")

  # Create zip from the skill folder (the folder containing SKILL.md + shared/)
  local zip_name="${skill_name}.zip"
  (cd "$(dirname "$skill_folder")" && zip -r "$DIST_DIR/$zip_name" "$(basename "$skill_folder")" -x "*.DS_Store")

  echo "✅ Packaged: $DIST_DIR/$zip_name"
}

if [ -z "$1" ]; then
  echo "Usage: $0 <skill-path|all>"
  echo ""
  echo "Examples:"
  echo "  $0 plugins/en/paper-analysis       # Package one skill"
  echo "  $0 plugins/zh/paper-review-zh      # Package one Chinese skill"
  echo "  $0 all                              # Package all skills"
  exit 1
fi

if [ "$1" = "all" ]; then
  echo "Packaging all skills..."
  for skill_dir in "$ROOT"/plugins/en/*/; do
    rel_path="${skill_dir#$ROOT/}"
    rel_path="${rel_path%/}"
    package_one "$rel_path"
  done
  for skill_dir in "$ROOT"/plugins/zh/*/; do
    rel_path="${skill_dir#$ROOT/}"
    rel_path="${rel_path%/}"
    package_one "$rel_path"
  done
  echo ""
  echo "All skills packaged in: $DIST_DIR/"
  ls -lh "$DIST_DIR"/*.zip
else
  package_one "$1"
fi
