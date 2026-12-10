# 01 — Quickstart (5-Minute Setup)

Choose how you want to run the Roblox Master Agent.

## 1. Clone the Kit

```bash
git clone https://github.com/Otterdays/roblox-master-agent.git
cd roblox-master-agent
```

## 2. Activate in Your Coding Agent

### Antigravity — Global Plugin Install (Recommended for Antigravity)
```bash
./scripts/install-antigravity-plugin.sh
```
This copies `.agents/plugins/roblox-master` into `~/.gemini/config/plugins/roblox-master`. Antigravity auto-discovers it on the next turn (and you can enable/disable it anytime from **Customizations → Plugins**).

> **Tip:** To update the global plugin later after pulling or editing rules/skills, just re-run `./scripts/install-antigravity-plugin.sh`.

### Claude Code, Codex, Cursor, T3 Code & Other `SKILL.md` Agents
```bash
# Installs all 9 skills into ~/.agents/skills and symlinks into Claude Code & Codex
./scripts/install-skills.sh --all
```
Or install only to `~/.agents/skills`:
```bash
./scripts/install-skills.sh
```

### Per-Project Scaffold (Best for keeping rules scoped to one game)
```bash
./scripts/new-roblox-game.sh ~/Projects/my-first-game
```
That copies `templates/starter-game/`, `.agents/plugins/roblox-master/`, and `CLAUDE.md` into your new game directory, updates `default.project.json`, and initializes a fresh git repo. Open `~/Projects/my-first-game` in Antigravity, Cursor, Claude Code, or Codex — `CLAUDE.md` and `AGENTS.md` point directly to the rules and all 9 skill playbooks.

- **Optional Community Skill Packs**: Run `./scripts/sync-community-skills.sh` to clone/inspect popular community packs (`EL4CTEO/roblox-skills`, `AshExplained/roblox-skills`, `MSayib/roblox-dev-skill`) into a local `community-skills/` folder for extra reference.

## 3. Install the Local Toolchain (Strongly Recommended)
The single biggest boost to agent code quality is giving it real static checks (`luau-lsp`, `selene`, `stylua`, `lune`). See **[02-TOOLCHAIN-AND-LINUX.md](./02-TOOLCHAIN-AND-LINUX.md)**—it takes ~2 minutes with `rokit`.

## 4. Connect Roblox Studio via MCP (Optional but Powerful)
Once Roblox Studio is running (via Vinegar on Linux, or natively on Windows/macOS), wire up the MCP server in **[03-MCP-SETUP.md](./03-MCP-SETUP.md)** so the agent can inspect instances, trigger playtests, read Output logs, and check screenshots.

## 5. Build Your First Vertical Slice
Open **[05-PROMPT-PLAYBOOK.md](./05-PROMPT-PLAYBOOK.md)** and paste Prompt #1 with your game idea!
