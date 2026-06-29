#!/usr/bin/env bash
# Wires every SKILL.md folder in the brain into ~/.claude/skills so Claude Code auto-loads it.
set -euo pipefail
BRAIN="${BRAIN:-$HOME/claude-brain}"
DEST="$HOME/.claude/skills"
mkdir -p "$DEST"
linked=0; skipped=0
link_repo() {
  repo="$1"; pfx="$2"
  while IFS= read -r skillmd; do
    dir="$(dirname "$skillmd")"
    base="$(basename "$dir")"
    name="${pfx}-${base}"
    if [ -e "$DEST/$name" ]; then
      h=$(echo -n "$dir" | cksum | cut -d' ' -f1)
      name="${pfx}-${base}-${h: -4}"
    fi
    if [ -e "$DEST/$name" ]; then skipped=$((skipped+1)); continue; fi
    ln -s "$dir" "$DEST/$name"
    linked=$((linked+1))
  done < <(find "$BRAIN/sources/$repo" -name SKILL.md)
}
link_repo alireza-claude-skills az
link_repo jeffallan-claude-skills jf
link_repo w95-corporate-skills corp
echo "Linked: $linked   Skipped(dupes): $skipped"
echo "Total symlinks now in ~/.claude/skills: $(find "$DEST" -maxdepth 1 -type l | wc -l | tr -d ' ')"
