#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="${HOME}/.claude/skills/startmux"

if [ -d "$SKILL_DIR" ]; then
  echo "startmux already installed at $SKILL_DIR"
  echo "To update: cd $SKILL_DIR && git pull"
  exit 0
fi

echo "Installing startmux skill..."
git clone https://github.com/yangliu2060/startmux.git "$SKILL_DIR"
echo "Done! Use /startmux in Claude Code to get started."
