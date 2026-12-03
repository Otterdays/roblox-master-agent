# Roblox Master Agent Kit

A reusable AI coding-agent kit and native **Antigravity** plugin (`Roblox Master`, v1.1.0) that turns AI assistants into a senior Roblox Studio game engineering partner. It bundles always-on `--!strict` Luau engineering guardrails, 8 specialized progressive-disclosure skills, a `VIBE PASS` creative-direction workflow, Roblox Studio MCP configurations, and a ready-to-run Rojo + Rokit + Lune starter game template.

## What It Provides

- **Always-On Engineering Rules** (`.agents/plugins/roblox-master/rules/AGENTS.md`)
  - Enforces `--!strict` Luau, `game:GetService(...)`, and modern engine APIs (forbids deprecated `wait`, `spawn`, `BodyVelocity`, `Ray.new`, `Region3`, legacy `Chat`, and two-arg `Instance.new`).
  - Mandates zero-trust server authority, explicit connection/instance cleanup, vertical-slice architecture, and verification-first checks.
- **8 Specialized Skills** (`.agents/plugins/roblox-master/skills/`, sorted alphabetically)
  - `luau-strict-craft` — `--!strict` Luau patterns, `task` library, buffers, cleanup (`Trove`/`Janitor`), and frame-budget optimization.
  - `roblox-architect` — Vertical-slice PRDs, 30-second core loops, Rojo DataModel layouts, and OOP vs. ECS (`jecs`) decisions.
  - `roblox-persistence-economy` — `ProfileStore` session-locking, schema migrations, atomic currency/inventory mutations, and idempotent `ProcessReceipt`.
  - `roblox-security-networking` — Exploit-resistant client-server boundaries, `Blink`/`Zap` typed remote schemas, rate limiting, and security audits.
  - `roblox-studio-mcp` — Operating official or community Roblox Studio MCP servers for DataModel inspection, playtests, Output logs, and viewport checks.
  - `roblox-toolchain-testing` — Managing `Rokit`, `Rojo`, `pesde`, `luau-lsp`, `Selene`, `StyLua`, `Lune` unit tests, and Open Cloud CI.
  - `roblox-ui-juice` — Code-first reactive UI (`Vide` / `Fusion`), cross-device scaling (mobile/console/PC), and game feel (springs, VFX, SFX, camera).
  - `roblox-vibe-pass` — Triggered via **`VIBE PASS`** (or **`VIBE PASS APPLY`**) for a 6-pillar Creative Director audit across gameplay feel, theme cohesion, lighting, asset quality, VFX/SFX, and UI-to-world harmony.
- **Starter Game Template** (`templates/starter-game/`)
  - Pre-configured Rojo project (`default.project.json`), Rokit toolchain manifest (`rokit.toml`), `Selene` + `StyLua` configs, `src/client` / `src/server` / `src/shared` layout, and automated check/test scripts (`scripts/check.sh`, `scripts/test.luau`).
- **Roblox Studio MCP Templates** (`templates/mcp/`)
  - Ready-to-adapt MCP JSON configs for Roblox Studio's official MCP and community servers (`boshyxd`, `chrrxs`).
- **Portable Agent Entrypoints** (`AGENTS.md`, `CLAUDE.md`)
  - Works natively in Antigravity and is portable to Cursor, Claude Code, and other `AGENTS.md`/`SKILL.md`-compatible agents.

---

## Installation & Usage

### 1. Choose Your Setup Path

- **Option A — Global Antigravity Plugin Install (Recommended)**
  - Installs the `roblox-master` plugin into `~/.gemini/config/plugins/roblox-master` so rules, skills, and `VIBE PASS` are available in every Antigravity workspace:
    ```bash
    ./scripts/install-antigravity-plugin.sh
    ```
  - Re-run the script anytime to update the global plugin after editing rules or skills.
  - Manage or toggle it under **Customizations → Plugins → Roblox Master** in Antigravity.

- **Option B — Scaffold a New Roblox Game Project**
  - Creates a standalone game repository pre-wired with `templates/starter-game/`, `.agents/plugins/roblox-master/`, `CLAUDE.md`, and an initialized git repo:
    ```bash
    ./scripts/new-roblox-game.sh ~/Projects/my-awesome-game
    cd ~/Projects/my-awesome-game
    rokit install
    ./scripts/check.sh
    ```
  - Open the new project folder in Antigravity (or Cursor / Claude Code) and start building.

- **Option C — Open This Repository Directly**
  - Opening `roblox-master-agent` as your workspace automatically activates `.agents/plugins/roblox-master/` with no global installation required.
  - Cursor and Claude Code pick up `AGENTS.md` and `CLAUDE.md` automatically.

### 2. Optional Integrations

- **Connect Roblox Studio via MCP**
  - Copy or adapt one of the configs in `templates/mcp/` into `~/.gemini/config/mcp_config.json` following [docs/03-MCP-SETUP.md](./docs/03-MCP-SETUP.md).
- **Sync Community Reference Skills**
  - Clone or update external community Roblox skill packs into `community-skills/` (gitignored):
    ```bash
    ./scripts/sync-community-skills.sh
    ```
- **Run a Creative Director Polish Pass**
  - Type `VIBE PASS` in chat for a 6-pillar review, or `VIBE PASS APPLY` to implement the highest-impact upgrades directly.

---

## Technical Details

### Repository Structure

```text
roblox-master-agent/
├── .agents/plugins/roblox-master/     # Native Antigravity plugin bundle (v1.1.0)
│   ├── assets/logo.svg                # Plugin icon
│   ├── plugin.json                    # Plugin manifest & suggested prompts
│   ├── README.md                      # Plugin-specific summary
│   ├── rules/AGENTS.md                # Always-on Roblox/Luau engineering rules
│   └── skills/                        # 8 progressive-disclosure skill playbooks
│       ├── luau-strict-craft/
│       ├── roblox-architect/
│       ├── roblox-persistence-economy/
│       ├── roblox-security-networking/
│       ├── roblox-studio-mcp/
│       ├── roblox-toolchain-testing/
│       ├── roblox-ui-juice/
│       └── roblox-vibe-pass/
├── docs/                              # Setup, toolchain, MCP & prompt guides
│   ├── 01-QUICKSTART.md
│   ├── 02-TOOLCHAIN-AND-LINUX.md
│   ├── 03-MCP-SETUP.md
│   ├── 04-RECOMMENDED-REPOS.md
│   └── 05-PROMPT-PLAYBOOK.md
├── scripts/                           # Kit automation scripts
│   ├── install-antigravity-plugin.sh  # Installs/updates global Antigravity plugin
│   ├── new-roblox-game.sh             # Scaffolds a new Roblox game workspace
│   └── sync-community-skills.sh       # Clones/pulls reference community skill repos
├── templates/
│   ├── mcp/                           # Official & community Studio MCP configs
│   └── starter-game/                  # Rojo + Rokit + Lune starter game template
├── AGENTS.md                          # Workspace entrypoint guide
├── CLAUDE.md                          # Claude Code / portable agent entrypoint
└── README.md                          # Project documentation
```

### Pinned Starter-Game Toolchain (`templates/starter-game/rokit.toml`)

- **Rojo** (`rojo-rbx/rojo@7.7.1`) — Filesystem-to-Roblox Studio syncing & sourcemap generation
- **Selene** (`Kampfkarren/selene@0.32.0`) — Luau static linter
- **StyLua** (`JohnnyMorganz/stylua@2.6.0`) — Luau code formatter
- **Lune** (`lune-org/lune@0.11.1`) — Headless Luau runtime for unit tests
- **luau-lsp** (`JohnnyMorganz/luau-lsp@1.68.1`) — Strict Luau type checking & analysis
- **Wally** (`UpliftGames/wally@0.3.2`) — Roblox package manager

### Verification Pipeline (`templates/starter-game/scripts/check.sh`)

1. `rojo sourcemap default.project.json --output sourcemap.json`
2. `stylua --check src scripts`
3. `selene src`
4. `luau-lsp analyze` (with `--sourcemap` / `--defs` when present)
5. `lune run scripts/test`

### Documentation Index

- [docs/01-QUICKSTART.md](./docs/01-QUICKSTART.md) — 5-minute setup for Antigravity, Cursor, and Claude Code
- [docs/02-TOOLCHAIN-AND-LINUX.md](./docs/02-TOOLCHAIN-AND-LINUX.md) — Installing Rokit, Rojo, Lune, `luau-lsp`, and Roblox Studio on Linux via Vinegar
- [docs/03-MCP-SETUP.md](./docs/03-MCP-SETUP.md) — Official & community Roblox Studio MCP server configuration
- [docs/04-RECOMMENDED-REPOS.md](./docs/04-RECOMMENDED-REPOS.md) — Curated open-source Roblox skills, MCPs, and libraries
- [docs/05-PROMPT-PLAYBOOK.md](./docs/05-PROMPT-PLAYBOOK.md) — Copy-paste prompts for vertical-slice game development
