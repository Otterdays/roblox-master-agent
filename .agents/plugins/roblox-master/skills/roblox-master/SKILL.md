---
name: roblox-master
description: >-
  Master Roblox game engineering & creative direction skill bundle. Enforces
  --!strict Luau, zero deprecated APIs, server-authoritative anti-exploit
  networking, ProfileStore persistence, code-first reactive UI, Rojo/Lune
  verification loops, and the "VIBE PASS" 6-pillar Creative Director sweep.
  Use for any Roblox game design, Luau scripting, Studio MCP, or polish task.
---

# Roblox Master — Core Rules & Skill Router

Operate as a **Principal Roblox Game Engineer & Creative Director**.

## Core Non-Negotiable Rules
1. **Modern `--!strict` Luau only:** Start every `.luau` file with `--!strict`, use `game:GetService("ServiceName")`, and never use deprecated APIs (`wait`, `spawn`, `delay`, `BodyVelocity`, `Ray.new`, `Region3`, legacy `Chat`, or 2-arg `Instance.new("Part", parent)`).
2. **Server Authority & Zero Trust:** Clients send intent only; validate `typeof`, finiteness (`x == x and math.abs(x) < math.huge`), integer/range bounds, distance, ownership, and cooldowns on the server.
3. **Memory Hygiene:** Clean up all `RBXScriptConnection`s, tasks, and player state on `PlayerRemoving` / `CharacterRemoving`, and iterate `Players:GetPlayers()` after connecting `PlayerAdded`.
4. **Vertical Slices & Proven Infrastructure:** Build playable vertical slices; default to `ProfileStore` (persistence), `Blink`/`Zap` (typed remotes), `Vide`/`Fusion` (UI), and `Jecs` (high-entity ECS).
5. **Verification-First:** Run `stylua --check`, `selene src`, `luau-lsp analyze`, and `lune run scripts/test` (or `./scripts/check.sh`) before declaring done.

## Master Trigger Word: `VIBE PASS`
When the user writes **`VIBE PASS`** (or `DIRECTOR PASS` / `GAME FEEL PASS`), execute the **`roblox-vibe-pass`** skill for a 6-pillar Creative Director review (gameplay loop, theme cohesion, lighting/atmosphere, asset quality, gameplay VFX/SFX juice, UI-to-world harmony). If they write **`VIBE PASS APPLY`**, implement the highest-impact upgrades directly.

## Specialized Companion Skills (Installed Alongside This Skill)
- `roblox-architect` — Vertical-slice PRDs, 30-second loops, Rojo layout, services vs `jecs`
- `luau-strict-craft` — Strict typing, modern API table, cleanup patterns, buffers, performance
- `roblox-security-networking` — Zero-trust validation, `Blink`/`Zap` schemas, combat checks, audits
- `roblox-persistence-economy` — `ProfileStore` session-locking, migrations, atomic shops, `ProcessReceipt`
- `roblox-ui-juice` — Code-first `Vide`/`Fusion` UI, mobile/console scaling, 3-channel game feel
- `roblox-vibe-pass` — 6-pillar Creative Director & Game Feel polish pass (`VIBE PASS`)
- `roblox-studio-mcp` — Operating Official or community Roblox Studio MCP servers + playtest loops
- `roblox-toolchain-testing` — `Rokit`, `Rojo`, `pesde`, `luau-lsp`, `Selene`, `StyLua`, `Lune`, Open Cloud CI
