#!/usr/bin/env bash
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_PLUGIN="$KIT_DIR/.agents/plugins/roblox-master"
DEST_ROOT="${HOME}/.gemini/config/plugins"
DEST_PLUGIN="${DEST_ROOT}/roblox-master"

if [[ ! -f "$SRC_PLUGIN/plugin.json" ]]; then
  echo "ERROR: Could not find plugin.json at $SRC_PLUGIN" >&2
  exit 1
fi

mkdir -p "$DEST_ROOT"

if [[ -e "$DEST_PLUGIN" || -L "$DEST_PLUGIN" ]]; then
  echo "Updating existing plugin at $DEST_PLUGIN..."
  rm -rf "$DEST_PLUGIN"
fi

cp -R "$SRC_PLUGIN" "$DEST_PLUGIN"

echo "Installed 'roblox-master' plugin to: $DEST_PLUGIN"
echo ""
echo "Next steps:"
echo "  1. Antigravity auto-discovers global plugins on the next turn."
echo "  2. Toggle or inspect it anytime under Customizations -> Plugins -> Roblox Master."
echo "  3. Optional: add a Roblox Studio MCP server to ~/.gemini/config/mcp_config.json (see docs/03-MCP-SETUP.md)."
