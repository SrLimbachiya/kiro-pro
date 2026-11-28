#!/bin/bash
# Install kiro-pro/.kiro into any project directory
# Usage:
#   ./install-kiro.sh [target-dir] [--symlink] [--force] [--global]

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_KIRO="$SCRIPT_DIR/.kiro"

TARGET_DIR="."
USE_SYMLINKS=false
FORCE=false
GLOBAL_INSTALL=false

show_help() {
  cat <<EOF
Kiro Pro Installer

Usage:
  ./install-kiro.sh [target-dir] [options]

Options:
  --symlink   Symlink .kiro instead of copying (recommended so updates propagate)
  --force     Overwrite existing .kiro in target directory
  --global    Install to ~/.config/kiro (experimental)
  -h, --help  Show this help message

Examples:
  ./install-kiro.sh /path/to/project --symlink
  ./install-kiro.sh /path/to/project --force
  ./install-kiro.sh .
EOF
  exit 0
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --global) GLOBAL_INSTALL=true; TARGET_DIR="$HOME/.config/kiro"; shift ;;
    --symlink) USE_SYMLINKS=true; shift ;;
    --force) FORCE=true; shift ;;
    --help|-h) show_help ;;
    *) TARGET_DIR="$1"; shift ;;
  esac
done

[ -d "$SOURCE_KIRO" ] || { echo "Error: $SOURCE_KIRO not found"; exit 1; }

mkdir -p "$TARGET_DIR"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
TARGET_KIRO="$TARGET_DIR/.kiro"

if [ -e "$TARGET_KIRO" ] || [ -L "$TARGET_KIRO" ]; then
  if [ "$FORCE" = true ]; then
    rm -rf "$TARGET_KIRO"
  else
    echo "Error: $TARGET_KIRO already exists. Pass --force to overwrite."
    exit 1
  fi
fi

if [ "$USE_SYMLINKS" = true ]; then
  ln -s "$SOURCE_KIRO" "$TARGET_KIRO"
  echo "✓ Symlinked: $TARGET_KIRO -> $SOURCE_KIRO"
else
  cp -R "$SOURCE_KIRO" "$TARGET_KIRO"
  echo "✓ Copied .kiro to: $TARGET_KIRO"
fi

STEERING_COUNT=$(find -L "$TARGET_KIRO/steering" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
AGENTS_COUNT=$(find -L "$TARGET_KIRO/agents" -name "*.json" 2>/dev/null | wc -l | tr -d ' ')
SKILLS_COUNT=$(find -L "$TARGET_KIRO/skills" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')
HOOKS_COUNT=$(find -L "$TARGET_KIRO/hooks" -name "*.kiro.hook" 2>/dev/null | wc -l | tr -d ' ')
TEMPLATES_COUNT=$(find -L "$TARGET_KIRO/templates" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')

echo ""
echo "Installed Kiro Pro:"
echo "  steering/  : $STEERING_COUNT files"
echo "  agents/    : $AGENTS_COUNT agents"
echo "  skills/    : $SKILLS_COUNT skills"
echo "  hooks/     : $HOOKS_COUNT hooks"
echo "  templates/ : $TEMPLATES_COUNT templates"
echo "  settings/  : mcp.json"
echo ""

if [ "$GLOBAL_INSTALL" = true ]; then
  echo "Note: Global ~/.config/kiro is experimental; project-level --symlink is recommended."
fi

echo "Next: Open the project in Kiro IDE and restart Kiro to activate hooks."
