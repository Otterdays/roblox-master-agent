#!/usr/bin/env bash
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="$KIT_DIR/community-skills"

mkdir -p "$OUT_DIR"

REPOS=(
  "https://github.com/EL4CTEO/roblox-skills.git|el4cteo-roblox-skills"
  "https://github.com/AshExplained/roblox-skills.git|ashexplained-roblox-skills"
  "https://github.com/MSayib/roblox-dev-skill.git|msayib-roblox-dev-skill"
)

for entry in "${REPOS[@]}"; do
  url="${entry%%|*}"
  folder="${entry##*|}"
  dest="$OUT_DIR/$folder"
  if [[ -d "$dest/.git" ]]; then
    echo "==> Updating $folder"
    git -C "$dest" pull --ff-only
  else
    echo "==> Cloning $folder"
    git clone --depth 1 "$url" "$dest"
  fi
done

echo ""
echo "Done! Community reference skills are synced in: $OUT_DIR"
