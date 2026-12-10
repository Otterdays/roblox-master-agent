#!/usr/bin/env bash
set -euo pipefail

# Install all 9 Roblox Master skills into ~/.agents/skills (or a custom dir),
# with optional symlinks into Claude Code (~/.claude/skills) and Codex (~/.codex/skills).

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_SKILLS="$KIT_DIR/.agents/plugins/roblox-master/skills"
DEST_DIR="${SKILLS_DIR:-$HOME/.agents/skills}"
LINK_CLAUDE=0
LINK_CODEX=0

usage() {
  cat <<'EOF'
Usage: ./scripts/install-skills.sh [options]

Options:
  --dest <dir>     Install skills into <dir> (default: ~/.agents/skills)
  --link-claude    Symlink installed skills into ~/.claude/skills
  --link-codex     Symlink installed skills into ~/.codex/skills
  --all            Install into ~/.agents/skills and symlink into Claude & Codex
  -h, --help       Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dest)
      DEST_DIR="$2"
      shift 2
      ;;
    --link-claude)
      LINK_CLAUDE=1
      shift
      ;;
    --link-codex)
      LINK_CODEX=1
      shift
      ;;
    --all)
      LINK_CLAUDE=1
      LINK_CODEX=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

mkdir -p "$DEST_DIR"
COUNT=0

for skill_dir in "$SRC_SKILLS"/*; do
  [[ -f "$skill_dir/SKILL.md" ]] || continue
  name="$(basename "$skill_dir")"
  target="$DEST_DIR/$name"

  rm -rf "$target"
  cp -R "$skill_dir" "$target"
  COUNT=$((COUNT + 1))

  if [[ "$LINK_CLAUDE" -eq 1 ]]; then
    mkdir -p "$HOME/.claude/skills"
    ln -sfn "$target" "$HOME/.claude/skills/$name"
  fi
  if [[ "$LINK_CODEX" -eq 1 ]]; then
    mkdir -p "$HOME/.codex/skills"
    ln -sfn "$target" "$HOME/.codex/skills/$name"
  fi
done

echo "Installed $COUNT Roblox Master skills into: $DEST_DIR"
if [[ "$LINK_CLAUDE" -eq 1 ]]; then
  echo "  -> Symlinked into: $HOME/.claude/skills"
fi
if [[ "$LINK_CODEX" -eq 1 ]]; then
  echo "  -> Symlinked into: $HOME/.codex/skills"
fi
