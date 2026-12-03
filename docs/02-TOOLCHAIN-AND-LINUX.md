# 02 — Modern Roblox Toolchain & Linux Setup

All core CLI tools (`rokit`, `rojo`, `lune`, `luau-lsp`, `selene`, `stylua`, `pesde`, `rbxcloud`) run **natively on Linux** (as well as macOS and Windows). That means an AI agent can write, format, lint, strict type-check, and unit-test 90% of your game natively in Linux before you even open Roblox Studio.

---

## 1. Install Rokit (Toolchain Manager)
[Rokit](https://github.com/rojo-rbx/rokit) installs and pins exact versions of `rojo`, `selene`, `stylua`, `lune`, `luau-lsp`, and `wally` per project.

```bash
curl -sSf https://raw.githubusercontent.com/rojo-rbx/rokit/main/scripts/install.sh | bash
```

Restart your shell (or add `~/.rokit/bin` to your `PATH`), then inside any project with `rokit.toml`:

```bash
rokit install
```

Verify the tools work:
```bash
rojo --version
selene --version
stylua --version
lune --version
luau-lsp --version
```

---

## 2. Download Roblox Global Types for `luau-lsp`
To let `luau-lsp analyze` catch hallucinated Roblox APIs, properties, and service methods offline:

```bash
curl -fsSL https://raw.githubusercontent.com/JohnnyMorganz/luau-lsp/main/scripts/globalTypes.d.luau -o globalTypes.d.luau
```

The starter game's `scripts/check.sh` automatically uses `globalTypes.d.luau` whenever it is present in the project root.

---

## 3. Package Management (`pesde` / `Wally`)
- **[pesde](https://github.com/pesde-pkg/pesde)** is the modern Luau package manager (supports native `pesde` packages, Wally packages via its bridge, and Git dependencies).
- Install via Rokit or official installer: https://pesde.dev
- Inside a project, add core production libraries like `ProfileStore`, `Vide` / `Fusion`, `Jecs`, or `Trove` instead of hand-rolling them.

---

## 4. Running Roblox Studio on Linux with Vinegar
Roblox does not ship a native Linux binary for Studio, so the standard Linux solution is **[Vinegar](https://github.com/vinegarhq/vinegar)** (Flatpak-based Wine runner tuned specifically for Roblox Studio).

### Install Vinegar (Flatpak — Recommended)
```bash
flatpak install flathub org.vinegarhq.Vinegar
```

### Launch Roblox Studio
```bash
flatpak run org.vinegarhq.Vinegar
```
- **Rojo Live Sync with Vinegar**: Run `rojo serve` natively in your Linux terminal (defaults to `localhost:34872`). Inside Roblox Studio (running under Vinegar), install the **Rojo** Studio plugin and click **Connect**—Wine/Vinegar shares `localhost`, so Rojo syncs seamlessly!
- **Alternative (Zero Local Studio)**: Build `.rbxl` files with `rojo build -o build.rbxl` and publish/test via **Roblox Open Cloud** (`Sleitnick/rbxcloud`) + the **Open Cloud Luau Execution API**.

---

## 5. Daily Verification Loop
Inside any project created from `templates/starter-game/`:

```bash
./scripts/check.sh
```

This runs in order:
1. `rojo sourcemap` (updates module graph for `luau-lsp`)
2. `stylua --check` (formatting)
3. `selene` (linting)
4. `luau-lsp analyze` (strict Luau + Roblox API type checking)
5. `lune run scripts/test` (headless unit tests)

Let the agent run `./scripts/check.sh` after every feature slice so it catches and fixes its own bugs automatically.
