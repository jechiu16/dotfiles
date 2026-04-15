#!/bin/bash
# dotfiles install script
# Usage: ./install.sh
# Creates symlinks from dotfiles repo into ~/.claude/

set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo "Installing dotfiles from $DOTFILES"

# ~/.claude/CLAUDE.md
mkdir -p ~/.claude
ln -sf "$DOTFILES/.claude/CLAUDE.md" ~/.claude/CLAUDE.md
echo "  linked CLAUDE.md"

# ~/.claude/commands/
mkdir -p ~/.claude/commands
for f in "$DOTFILES/.claude/commands/"*.md; do
  name="$(basename "$f")"
  ln -sf "$f" ~/.claude/commands/"$name"
  echo "  linked commands/$name"
done

echo ""
echo "Done. $(ls "$DOTFILES/.claude/commands/" | wc -l | tr -d ' ') skills installed."
