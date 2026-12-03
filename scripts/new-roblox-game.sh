#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <target-game-directory>" >&2
  echo "Example: $0 ~/Projects/my-roblox-game" >&2
  exit 1
fi

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_DIR="$1"

if [[ -e "$TARGET_DIR" ]]; then
  echo "ERROR: Target directory already exists: $TARGET_DIR" >&2
  exit 1
fi

GAME_NAME="$(basename "$TARGET_DIR")"

mkdir -p "$TARGET_DIR/.agents/plugins"
cp -R "$KIT_DIR/templates/starter-game/." "$TARGET_DIR/"
cp -R "$KIT_DIR/.agents/plugins/roblox-master" "$TARGET_DIR/.agents/plugins/roblox-master"
cp "$KIT_DIR/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"

# Set the Rojo project name to match the new folder
python3 - "$TARGET_DIR/default.project.json" "$GAME_NAME" <<'PY'
import json, sys
path, name = sys.argv[1], sys.argv[2]
with open(path, "r", encoding="utf-8") as f:
    data = json.load(f)
data["name"] = name
with open(path, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY

chmod +x "$TARGET_DIR/scripts/check.sh"

if command -v git >/dev/null 2>&1; then
  git -C "$TARGET_DIR" init -q
fi

echo "Scaffolded new Roblox game project at: $TARGET_DIR"
echo ""
echo "Next steps:"
echo "  1. cd \"$TARGET_DIR\""
echo "  2. rokit install   # installs rojo, selene, stylua, lune, luau-lsp, wally"
echo "  3. ./scripts/check.sh"
echo "  4. Open \"$TARGET_DIR\" as your workspace in Antigravity and use docs/05-PROMPT-PLAYBOOK.md!"
