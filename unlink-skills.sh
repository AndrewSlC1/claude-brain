#!/usr/bin/env bash
# Removes only the brain's symlinks from ~/.claude/skills (leaves real skills untouched).
set -euo pipefail
DEST="$HOME/.claude/skills"
n=0
for l in "$DEST"/*; do
  [ -L "$l" ] || continue
  tgt="$(readlink "$l")"
  case "$tgt" in *"/claude-brain/sources/"*) rm "$l"; n=$((n+1));; esac
done
echo "Removed $n brain symlinks from $DEST"
