#!/usr/bin/env bash
# Bootstrap "the brain" on any new machine.
# Usage:  git clone <your-fork-url> ~/claude-brain && ~/claude-brain/install.sh
set -euo pipefail
BRAIN="$(cd "$(dirname "$0")" && pwd)"
echo "Linking all skills from $BRAIN into ~/.claude/skills ..."
BRAIN="$BRAIN" "$BRAIN/link-skills.sh"
echo
echo "Done. Restart Claude Code to load the skills."
echo "Official Anthropic plugins still need to be added once via /plugin (see README.md)."
