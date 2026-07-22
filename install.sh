#!/usr/bin/env bash
# Installs the mike-pov skill for Claude Code.
# Default: global (~/.claude/skills). Use --project to install into ./.claude/skills of the current directory.
set -euo pipefail

TARGET="${HOME}/.claude/skills"
if [[ "${1:-}" == "--project" ]]; then
  TARGET="$(pwd)/.claude/skills"
elif [[ -n "${1:-}" ]]; then
  echo "Usage: ./install.sh [--project]" >&2
  exit 1
fi

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills/mike-pov"
if [[ ! -f "$SRC/SKILL.md" || ! -f "$SRC/FRAMEWORKS.md" ]]; then
  echo "Error: skill files not found at $SRC (run from the cloned repo)" >&2
  exit 1
fi

mkdir -p "$TARGET/mike-pov"
cp "$SRC/SKILL.md" "$SRC/FRAMEWORKS.md" "$TARGET/mike-pov/"

echo "Installed mike-pov to $TARGET/mike-pov"
echo "Restart Claude Code, then try:"
echo "  /mike-pov should I add an LLM re-ranker on top of my rule-based matcher?"
