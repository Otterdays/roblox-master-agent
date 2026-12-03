# 01 — Quickstart (5-Minute Setup)

Choose how you want to run the Roblox Master Agent.

## 1. Activate in Antigravity

### Global Install (Best if you build multiple Roblox projects)
```bash
cd ~/Desktop/roblox-master-agent
./scripts/install-antigravity-plugin.sh
```
This copies `.agents/plugins/roblox-master` into `~/.gemini/config/plugins/roblox-master`. Antigravity auto-discovers it on the next turn (and you can enable/disable it anytime from **Customizations → Plugins**).

> **Tip:** To update the global plugin later after tweaking rules or skills in this Desktop folder, just re-run `./scripts/install-antigravity-plugin.sh`.

### Per-Project Install (Best for keeping rules scoped to one game)
```bash
./scripts/new-roblox-game.sh ~/Projects/my-first-game
```
That copies `templates/starter-game/` **and** `.agents/plugins/roblox-master/` into your new game directory. Open `~/Projects/my-first-game` as your active workspace in Antigravity.

## 2. Activate in Cursor or Claude Code (Portable)
- **Cursor**: Open any project scaffolded with `new-roblox-game.sh`. Cursor picks up `AGENTS.md` and `.agents/plugins/roblox-master/skills/*/SKILL.md`.
- **Claude Code**: `CLAUDE.md` points Claude directly to the rules and all 7 skill playbooks.
- **Optional Community Skill Packs**: Run `./scripts/sync-community-skills.sh` to clone/inspect popular community packs (`EL4CTEO/roblox-skills`, `AshExplained/roblox-skills`, `MSayib/roblox-dev-skill`) into a local `community-skills/` folder for extra reference.

## 3. Install the Local Toolchain (Strongly Recommended)
The single biggest boost to agent code quality is giving it real static checks (`luau-lsp`, `selene`, `stylua`, `lune`). See **[02-TOOLCHAIN-AND-LINUX.md](./02-TOOLCHAIN-AND-LINUX.md)**—it takes ~2 minutes with `rokit`.

## 4. Connect Roblox Studio via MCP (Optional but Powerful)
Once Roblox Studio is running (via Vinegar on Linux, or natively on Windows/macOS), wire up the MCP server in **[03-MCP-SETUP.md](./03-MCP-SETUP.md)** so the agent can inspect instances, trigger playtests, read Output logs, and check screenshots.

## 5. Build Your First Vertical Slice
Open **[05-PROMPT-PLAYBOOK.md](./05-PROMPT-PLAYBOOK.md)** and paste Prompt #1 with your game idea!
