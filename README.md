<p align="center">
  <img src=".agents/plugins/roblox-master/assets/logo.svg" alt="Roblox Master Logo" width="84" />
</p>

<h1 align="center">Roblox Master Agent Kit</h1>

<p align="center">
  <strong>Turn your AI coding agent into a principal Roblox Studio game engineer &amp; creative director.</strong>
</p>

<p align="center">
  <a href=".agents/plugins/roblox-master/skills"><img src="https://img.shields.io/badge/Agent_Skills-9_Playbooks-blueviolet" alt="9 Agent Skills" /></a>
  <a href=".agents/plugins/roblox-master/plugin.json"><img src="https://img.shields.io/badge/Antigravity_Plugin-v1.1.0-0ea5e9" alt="Antigravity Plugin v1.1.0" /></a>
  <a href="templates/starter-game/rokit.toml"><img src="https://img.shields.io/badge/Luau---!strict-f59e0b" alt="Luau strict" /></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-green.svg" alt="MIT License" /></a>
</p>

---

AI agents building Roblox games usually fall into the same four traps: hallucinating deprecated 2018 APIs (`wait()`, `BodyVelocity`, `Ray.new`), trusting client `RemoteEvent` payloads, leaking `RBXScriptConnection`s, and stopping at flat greybox prototypes.

**Roblox Master Agent Kit** fixes that with always-on `--!strict` Luau guardrails, **9 modular progressive-disclosure skills** (`SKILL.md`), a **`VIBE PASS`** 6-pillar Creative Director workflow, Roblox Studio MCP templates, and a ready-to-run **Rojo + Rokit + Lune** starter game with a 5-step static verification loop.

Works natively as an **Antigravity plugin** and portably across **Claude Code, Codex, Cursor, T3 Code**, and any `AGENTS.md` / `SKILL.md`-compatible agent.

---

## Quickstart

```bash
git clone https://github.com/Otterdays/roblox-master-agent.git
cd roblox-master-agent
```

Choose your setup:

| Setup | Command | Best for |
|---|---|---|
| **Antigravity Plugin (Global)** | `./scripts/install-antigravity-plugin.sh` | Native plugin under `~/.gemini/config/plugins/roblox-master` (always-on rules + skills) |
| **Claude Code / Codex / `~/.agents`** | `./scripts/install-skills.sh --all` | Installs all 9 `SKILL.md` playbooks to `~/.agents/skills` and symlinks into Claude & Codex |
| **Scaffold a New Roblox Game** | `./scripts/new-roblox-game.sh ~/Projects/my-game` | Spins up a git-initialized Rojo + Rokit + Lune project with the plugin & `CLAUDE.md` pre-wired |
| **Workspace-Only** | Open this repo directly | Instant activation in Antigravity, Cursor, or Claude Code with zero global install |

After scaffolding a new game, install the pinned CLI toolchain and run the verification pipeline:

```bash
cd ~/Projects/my-game
rokit install
./scripts/check.sh
```

---

## The 9 Agent Skills

Every skill lives in [`.agents/plugins/roblox-master/skills/`](.agents/plugins/roblox-master/skills/) and loads on demand so your context stays lean:

| Skill | Focus |
|---|---|
| [`roblox-master`](.agents/plugins/roblox-master/skills/roblox-master/SKILL.md) | Umbrella router & non-negotiable engineering rules + `VIBE PASS` trigger |
| [`roblox-architect`](.agents/plugins/roblox-master/skills/roblox-architect/SKILL.md) | Vertical-slice PRDs, 30-second core loops, Rojo DataModel layouts, services vs. ECS (`jecs`) |
| [`luau-strict-craft`](.agents/plugins/roblox-master/skills/luau-strict-craft/SKILL.md) | `--!strict` Luau patterns, `task` library, buffers, `Trove`/`Janitor` cleanup, frame-budget hygiene |
| [`roblox-security-networking`](.agents/plugins/roblox-master/skills/roblox-security-networking/SKILL.md) | Zero-trust server authority, `Blink`/`Zap` typed remote schemas, rate limiting, anti-exploit audits |
| [`roblox-persistence-economy`](.agents/plugins/roblox-master/skills/roblox-persistence-economy/SKILL.md) | `ProfileStore` session-locking, schema migrations, atomic shops, idempotent `ProcessReceipt` |
| [`roblox-ui-juice`](.agents/plugins/roblox-master/skills/roblox-ui-juice/SKILL.md) | Code-first reactive UI (`Vide` / `Fusion`), mobile/console scaling, springs, VFX/SFX, camera feel |
| [`roblox-vibe-pass`](.agents/plugins/roblox-master/skills/roblox-vibe-pass/SKILL.md) | **`VIBE PASS`** / **`VIBE PASS APPLY`** — 6-pillar Creative Director & game-feel polish sweep |
| [`roblox-studio-mcp`](.agents/plugins/roblox-master/skills/roblox-studio-mcp/SKILL.md) | Operating official or community Roblox Studio MCP servers for DataModel inspection, playtests & screenshots |
| [`roblox-toolchain-testing`](.agents/plugins/roblox-master/skills/roblox-toolchain-testing/SKILL.md) | `Rokit`, `Rojo`, `pesde`, `luau-lsp`, `Selene`, `StyLua`, headless `Lune` unit tests, and Open Cloud CI |

---

## Always-On Engineering Guardrails

Defined in [`.agents/plugins/roblox-master/rules/AGENTS.md`](.agents/plugins/roblox-master/rules/AGENTS.md):

| Enforced | Forbidden |
|---|---|
| `--!strict` Luau & `game:GetService(...)` | `wait()`, `spawn()`, `delay()`, legacy `Chat` |
| `LinearVelocity`, `AlignPosition`, `workspace:Raycast`, `OverlapParams` | `BodyVelocity`, `Ray.new`, `Region3`, 2-arg `Instance.new("Part", parent)` |
| Server-authoritative intent validation (`typeof`, NaN/Inf, range, distance, cooldown) | Client-dictated damage, currency, ownership, or teleports |
| Explicit cleanup (`PlayerRemoving`, `CharacterRemoving`, `Trove`/`Janitor`) | Untracked `RBXScriptConnection`s or unbounded `Heartbeat` churn |
| Proven libraries (`ProfileStore`, `Blink`/`Zap`, `Vide`/`Fusion`, `Jecs`) | Hand-rolled DataStore locks or fragile raw remotes |

---

## `VIBE PASS` — Creative Director Mode

Drop **`VIBE PASS`** into any prompt to trigger [`roblox-vibe-pass`](.agents/plugins/roblox-master/skills/roblox-vibe-pass/SKILL.md) for a structured 6-pillar polish sweep:

1. **Gameplay Loop Feel** — pacing, responsiveness, moment-to-moment feedback
2. **Theme Cohesion** — unified aesthetic and world identity
3. **Visuals, Lighting & Atmosphere** — `Atmosphere`, `Bloom`, `ColorCorrection`, contrast
4. **Asset Quality** — silhouettes, proportions, material variety
5. **Gameplay VFX & SFX Juice** — hit stops, particles, pitch-varied audio, camera shake
6. **UI-to-World Harmony** — HUD typography, motion, and cross-device ergonomics

Use **`VIBE PASS`** for an audit + prioritized action plan, or **`VIBE PASS APPLY`** to implement the highest-impact upgrades directly.

---

## Starter Game & Verification Pipeline

[`templates/starter-game/`](templates/starter-game/) pins the modern Luau toolchain via [`rokit.toml`](templates/starter-game/rokit.toml) (`rojo@7.7.1`, `selene@0.32.0`, `stylua@2.6.0`, `lune@0.11.1`, `luau-lsp@1.68.1`, `wally@0.3.2`) — all native on Linux, macOS, and Windows.

Running [`./scripts/check.sh`](templates/starter-game/scripts/check.sh) executes the full offline verification loop before you even touch Studio:

```text
1. rojo sourcemap default.project.json --output sourcemap.json
2. stylua --check src scripts
3. selene src
4. luau-lsp analyze          # with --sourcemap & globalTypes.d.luau when present
5. lune run scripts/test     # headless Luau unit tests
```

---

## Repository Map & Docs

```text
roblox-master-agent/
├── .agents/plugins/roblox-master/    # Native Antigravity plugin & all 9 SKILL.md playbooks
│   ├── assets/logo.svg
│   ├── plugin.json
│   ├── rules/AGENTS.md               # Always-on Roblox/Luau engineering guardrails
│   └── skills/                       # 9 progressive-disclosure skills (roblox-master + 8 playbooks)
├── docs/                             # Step-by-step setup, toolchain, MCP & prompt guides
├── scripts/
│   ├── install-antigravity-plugin.sh # Global Antigravity plugin installer
│   ├── install-skills.sh             # Cross-agent skill installer (~/.agents, Claude, Codex)
│   ├── new-roblox-game.sh            # Scaffolds a new Rojo + Rokit + Lune game repo
│   └── sync-community-skills.sh      # Clones/updates reference community Roblox skill packs
├── templates/
│   ├── mcp/                          # Official & community Roblox Studio MCP JSON configs
│   └── starter-game/                 # Pre-wired Rojo + Rokit + Selene + StyLua + Lune starter
├── AGENTS.md                         # Workspace orientation for coding agents
├── CLAUDE.md                         # Portable Claude Code / agent entrypoint
└── LICENSE                           # MIT
```

### Guides
- [01 — Quickstart (5-Minute Setup)](./docs/01-QUICKSTART.md)
- [02 — Modern Roblox Toolchain & Linux (Vinegar) Setup](./docs/02-TOOLCHAIN-AND-LINUX.md)
- [03 — Connecting Roblox Studio MCP Servers](./docs/03-MCP-SETUP.md)
- [04 — Curated Roblox Ecosystem Repos](./docs/04-RECOMMENDED-REPOS.md)
- [05 — Copy-Paste Prompt Playbook](./docs/05-PROMPT-PLAYBOOK.md)

## License

MIT — see [LICENSE](./LICENSE).
