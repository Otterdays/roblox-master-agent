# Roblox Master (Antigravity Plugin)

A self-contained Antigravity plugin (and portable `SKILL.md` bundle) that turns an AI coding agent into a senior Roblox Studio game engineering partner.

## What's Inside

- **`rules/AGENTS.md`** — Always-on Roblox & Luau engineering guardrails (strict typing, zero deprecated APIs, server-authoritative security, cleanup discipline, verification-first loop).
- **9 Progressive-Disclosure Skills (`skills/*/SKILL.md`)**:
  1. `roblox-master` — Core non-negotiable rules summary & skill router (plus `VIBE PASS` trigger).
  2. `roblox-architect` — Vertical-slice game design, PRDs, DataModel & Rojo layout, ECS (`jecs`) vs OOP decisions.
  3. `luau-strict-craft` — Modern `--!strict` Luau, `task` library, buffers, memory/connection cleanup, and performance budgets.
  4. `roblox-security-networking` — Server-authoritative design, `Blink`/`Zap` schemas, RemoteEvent validation, rate-limiting, and anti-exploit audits.
  5. `roblox-persistence-economy` — `ProfileStore` session-locking, schema migrations, atomic economies, and idempotent `ProcessReceipt`.
  6. `roblox-ui-juice` — Code-first reactive UI (`Vide` / `Fusion`), cross-device scaling (mobile/console/PC), and game feel (springs, VFX, SFX, camera).
  7. `roblox-vibe-pass` — Master trigger **`VIBE PASS`** (`VIBE PASS APPLY` to auto-implement): 6-pillar Creative Director pass over gameplay feel, theme cohesion, visuals/lighting/atmosphere, asset quality, gameplay VFX/SFX, and UI-to-world harmony.
  8. `roblox-studio-mcp` — Operating Roblox Studio's official MCP server or community MCP servers for DataModel inspection, playtesting, and visual verification.
  9. `roblox-toolchain-testing` — `Rokit`, `Rojo`, `pesde`, `luau-lsp`, `Selene`, `StyLua`, `Lune` headless testing, and Open Cloud CI.

## Installing Globally

From the parent `roblox-master-agent/` folder:

```bash
# Native Antigravity plugin (~/.gemini/config/plugins/roblox-master)
./scripts/install-antigravity-plugin.sh

# Portable skills for ~/.agents/skills, Claude Code, and Codex
./scripts/install-skills.sh --all
```

Or simply open any project containing `.agents/plugins/roblox-master/` as your active workspace.
