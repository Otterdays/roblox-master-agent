# Roblox Master Agent Kit — Workspace Guide

This directory is a reusable Roblox game-development agent kit.

- Core Roblox engineering rules and 9 progressive-disclosure skills (`roblox-master` router + 8 specialized playbooks) live inside `.agents/plugins/roblox-master/`.
- When asked to create a new Roblox game, scaffold it using `./scripts/new-roblox-game.sh <target-dir>` (or copy `templates/starter-game/`) rather than writing game source code directly inside this kit root.
- To install skills globally across agents (`~/.agents/skills`, Claude Code, Codex), use `./scripts/install-skills.sh`; for the native Antigravity plugin, use `./scripts/install-antigravity-plugin.sh`.
- Refer the user to `docs/` for setup guides (Quickstart, Toolchain & Linux/Vinegar, Studio MCP configuration, curated GitHub repos, and prompt templates).
