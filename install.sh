#!/usr/bin/env bash
# Bootstrap s1lph's AI pack on a new machine.
# Reproduces: global CLAUDE.md, personal skills & commands, and Claude Code plugins.
#
# Usage:
#   git clone https://github.com/s1lph/s1lph-s-AI-pack.git
#   cd s1lph-s-AI-pack && bash install.sh
#
# Requires: Claude Code installed (brew install --cask claude-code).

set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "==> Installing global CLAUDE.md, skills & commands into $CLAUDE_DIR"
mkdir -p "$CLAUDE_DIR/skills" "$CLAUDE_DIR/commands"
cp -R "$HERE/skills/."   "$CLAUDE_DIR/skills/"
cp -R "$HERE/commands/." "$CLAUDE_DIR/commands/"
[ -f "$HERE/CLAUDE.md" ] && cp "$HERE/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"

if ! command -v claude >/dev/null 2>&1; then
  echo "!! 'claude' not found on PATH. Install Claude Code first:"
  echo "     brew install --cask claude-code"
  echo "   Then re-run this script to add plugins."
  exit 0
fi

echo "==> Adding Claude Code marketplaces"
claude plugin marketplace add obra/Superpowers                    || true
claude plugin marketplace add anthropics/claude-code              || true
claude plugin marketplace add mukul975/Anthropic-Cybersecurity-Skills || true

echo "==> Installing plugins"
claude plugin install superpowers@superpowers-dev                       || true
claude plugin install frontend-design@claude-code-plugins               || true
claude plugin install cybersecurity-skills@anthropic-cybersecurity-skills || true

echo
echo "==> Done. Installed plugins:"
claude plugin list 2>/dev/null | grep -E "❯|Status" || true
echo
echo "Restart Claude Code for the new plugins/skills to load."
echo
echo "Optional — headroom context-compression CLI (Python 3.10+, not included by default):"
echo "  brew install pipx && pipx install \"headroom-ai[proxy]\"   # then: headroom wrap claude"
