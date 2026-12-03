# 04 — Curated Roblox Ecosystem Repos

A vetted shortlist of open-source repositories that pair best with an AI Roblox game-making agent.

## 1. Community Agent Skill Packs (`SKILL.md`)
You can pull any of these for extra reference using `./scripts/sync-community-skills.sh`:

| Repository | Focus |
| :--- | :--- |
| [EL4CTEO/roblox-skills](https://github.com/EL4CTEO/roblox-skills) | ~23 modular skills verified against modern Roblox APIs (Luau, UI, physics, monetization, security, Studio MCP). |
| [AshExplained/roblox-skills](https://github.com/AshExplained/roblox-skills) | ~34 lifecycle skills covering ideation, PRDs, vertical slices, combat, economy, mobile UI, QA, and live-ops. |
| [MSayib/roblox-dev-skill](https://github.com/MSayib/roblox-dev-skill) | Concentrated Roblox/Luau engineering & anti-exploit reference pack with Studio MCP routing. |

## 2. Studio MCP Servers
| Repository | Strength |
| :--- | :--- |
| Built-in Roblox Studio MCP | Official, zero external plugin install (Windows/macOS). |
| [Chrrxs/robloxstudio-mcp](https://github.com/Chrrxs/robloxstudio-mcp) | Playtest automation, multi-peer debugging, viewport screenshots. |
| [jundayoo/roblox-studio-ultimate-mcp](https://github.com/jundayoo/roblox-studio-ultimate-mcp) | 40+ specialized Studio manipulation tools. |
| [boshyxd/robloxstudio-mcp](https://github.com/boshyxd/robloxstudio-mcp) | Lightweight `npx` MCP server + Studio plugin bridge. |
| [EL4CTEO/rbx-studio-mcp](https://github.com/EL4CTEO/rbx-studio-mcp) | 35+ tools + console panel for coding agents. |
| [hope1026/weppy-roblox-mcp](https://github.com/hope1026/weppy-roblox-mcp) | Terrain, lighting, assets, bidirectional project sync. |
| [frrazer/roblox-devproducts-mcp](https://github.com/frrazer/roblox-devproducts-mcp) | Open Cloud MCP for Developer Products & Game Passes. |

## 3. Core External Toolchain
| Tool | Repo | Role |
| :--- | :--- | :--- |
| **Rokit** | [rojo-rbx/rokit](https://github.com/rojo-rbx/rokit) | Per-project CLI toolchain manager (`rokit.toml`). |
| **Rojo** | [rojo-rbx/rojo](https://github.com/rojo-rbx/rojo) | Syncs filesystem code into Studio / builds `.rbxl`. |
| **Argon** | [argon-rbx/argon-roblox](https://github.com/argon-rbx/argon-roblox) | Two-way sync alternative to Rojo. |
| **pesde** | [pesde-pkg/pesde](https://github.com/pesde-pkg/pesde) | Modern Luau/Roblox/Lune package manager. |
| **luau-lsp** | [JohnnyMorganz/luau-lsp](https://github.com/JohnnyMorganz/luau-lsp) | Strict Luau static type checker & editor LSP. |
| **Selene** | [Kampfkarren/selene](https://github.com/Kampfkarren/selene) | Fast Luau linter. |
| **StyLua** | [JohnnyMorganz/stylua](https://github.com/JohnnyMorganz/stylua) | Opinionated Luau code formatter. |
| **Lune** | [lune-org/lune](https://github.com/lune-org/lune) | Standalone Luau runtime for headless unit tests & build scripts. |
| **roblox-ts** | [roblox-ts/roblox-ts](https://github.com/roblox-ts/roblox-ts) | TypeScript-to-Luau compiler (great alternative if you prefer TS + `tsc`). |
| **Vinegar** | [vinegarhq/vinegar](https://github.com/vinegarhq/vinegar) | Runs Roblox Studio smoothly on Linux. |

## 4. Production Luau Libraries
| Category | Repo | Why Agents Should Default to It |
| :--- | :--- | :--- |
| **Data Persistence** | [MadStudioRoblox/ProfileStore](https://github.com/MadStudioRoblox/ProfileStore) | Session-locked DataStore standard with crash protection. |
| **Networking** | [1Axen/blink](https://github.com/1Axen/blink) | Schema-compiled, typed, buffer-packed remotes (also see Zap). |
| **UI (Minimal)** | [centau/vide](https://github.com/centau/vide) | Ultra-fast fine-grained reactive UI in pure Luau. |
| **UI (Motion)** | [Elttob/Fusion](https://github.com/Elttob/Fusion) | Declarative UI with built-in spring/tween animations. |
| **ECS** | [Ukendio/jecs](https://github.com/Ukendio/jecs) | Fast Luau Entity Component System for high-entity games. |
| **Open Cloud CLI** | [Sleitnick/rbxcloud](https://github.com/Sleitnick/rbxcloud) | CI/CD publishing, DataStores, Open Cloud Luau execution. |
| **Asset Pipeline** | [jackTabsCode/asphalt](https://github.com/jackTabsCode/asphalt) | Uploads images/audio/SVGs and generates typed Luau modules. |
| **Infra-as-Code** | [blake-mealey/mantle](https://github.com/blake-mealey/mantle) | Declarative game universe, places, badges & dev products. |
