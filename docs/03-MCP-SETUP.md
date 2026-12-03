# 03 — Connecting Roblox Studio MCP Servers

Connecting a **Model Context Protocol (MCP)** server gives the agent live read/write access to your open Roblox Studio place—inspecting the DataModel, editing 3D scenes/lighting, triggering playtests, reading Output logs, and (on community servers) capturing viewport screenshots.

> **Important:** MCP server configs are intentionally kept in `templates/mcp/` instead of bundled active inside `plugin.json` so the plugin stays error-free when Roblox Studio isn't installed or running yet. Copy your chosen config into `~/.gemini/config/mcp_config.json` (or into `.agents/plugins/roblox-master/mcp_config.json`) once you install the server.

---

## Option 1: Official Built-in Roblox Studio MCP Server (Easiest)
Roblox ships a native MCP server directly inside Roblox Studio.

1. Open **Roblox Studio** and load your place.
2. Open the **Assistant** widget (top-right).
3. Click **`...`** → **Manage MCP Servers**.
4. Toggle ON **Enable Studio as an MCP server**.
5. Click **JSON configuration** inside that panel and copy the exact `command` and `args` generated for your machine.
6. Paste that entry into `~/.gemini/config/mcp_config.json` (see `templates/mcp/mcp_config.official-studio.json` for the exact structure).

*(On Linux/Vinegar: if Studio's native stdio command points to a Windows/Wine path, community HTTP-bridge MCP servers like Option 2 or Option 3 below are often much smoother because the Studio plugin talks to a native Linux Node/Rust server over `localhost`!)*

---

## Option 2: `Chrrxs/robloxstudio-mcp` (Best for Playtests, Debugging & Screenshots)
- Repo: https://github.com/Chrrxs/robloxstudio-mcp
- **Why pick it:** Built specifically for agentic verification loops—supports playtest start/stop, server/client multi-peer eval, input simulation, console log capture, and viewport screenshots.
- **Setup:**
  1. Clone the repo and install the Studio plugin into Roblox Studio's Plugins folder (under Vinegar, your Studio plugins folder lives inside Vinegar's Wine prefix `AppData/Local/Roblox/Plugins`).
  2. Enable **Allow HTTP Requests** in Studio Game Settings (for local bridge) if required by the plugin.
  3. Add the server entry from `templates/mcp/mcp_config.community-chrrxs.json` to `~/.gemini/config/mcp_config.json`.

---

## Option 3: `boshyxd/robloxstudio-mcp` (Popular Lightweight Bridge)
- Repo: https://github.com/boshyxd/robloxstudio-mcp
- **Why pick it:** Quick `npx`-friendly Node bridge with a straightforward Studio plugin.
- **Setup:** Install the Studio plugin from the repo releases, then add `templates/mcp/mcp_config.community-boshyxd.json` to `~/.gemini/config/mcp_config.json`.

---

## Other Notable MCP Servers
- **[jundayoo/roblox-studio-ultimate-mcp](https://github.com/jundayoo/roblox-studio-ultimate-mcp)** — 40+ granular Studio tools designed to avoid brittle string-replace script edits.
- **[EL4CTEO/rbx-studio-mcp](https://github.com/EL4CTEO/rbx-studio-mcp)** — 35+ tools with editor-safe script updates; pairs with `EL4CTEO/roblox-skills`.
- **[hope1026/weppy-roblox-mcp](https://github.com/hope1026/weppy-roblox-mcp)** — Terrain generation, lighting, asset management, and bidirectional sync.
- **[frrazer/roblox-devproducts-mcp](https://github.com/frrazer/roblox-devproducts-mcp)** — Open Cloud MCP for managing Developer Products and Game Passes without touching Studio.

---

## Verifying the Connection in Antigravity
1. Open **Additional Options (`...`) → MCP Servers** in Antigravity and confirm your Roblox server shows connected.
2. Keep Roblox Studio open with a place loaded (and not paused on a modal dialog).
3. Ask the agent: *"Inspect the top-level services in my open Roblox Studio place using MCP and summarize what's in Workspace."*
