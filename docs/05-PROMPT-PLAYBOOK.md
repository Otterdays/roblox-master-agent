# 05 — Prompt Playbook for Building Roblox Games

Copy, adapt, and feed these prompts to your Roblox Master agent. Each one enforces the workflow that produces clean, playable, shippable games instead of broken walls of code.

---

## Prompt 1 — Concept → Vertical-Slice PRD (Always Start Here)
> Use the `roblox-architect` skill. I want to build a Roblox game about **[YOUR IDEA: e.g., a co-op dungeon-crawling fishing RPG where players cast off floating islands]**.
>
> Before writing any code:
> 1. Define the **30-second core gameplay loop**.
> 2. Write a **State Ownership Table** (Server vs Client-predicted vs Client-cosmetic) and **Network Contract**.
> 3. Identify the top 3 exploit vectors and the exact server checks that stop them.
> 4. Break the build into **Slices 0 through 4** so we can playtest Slice 1 within 15 minutes.

---

## Prompt 2 — Implement Slice 1 (Greybox Playable Loop)
> Build **Slice 1** only (no shop, no cosmetics, no fancy menus yet).
> - Follow `luau-strict-craft` and `roblox-security-networking`.
> - Put pure game math/formulas in `src/shared/` so we can unit-test them with Lune.
> - Wire up server-authoritative remotes and a minimal greybox world/spawner so I can press Play and experience the full 30-second loop immediately.
> - Run `./scripts/check.sh` and fix every formatting, lint, type, and Lune test issue before reporting back.

---

## Prompt 3 — Add Bulletproof Persistence & Economy (Slice 2)
> Use `roblox-persistence-economy`. Add a `DataService` built on **ProfileStore** (with `SchemaVersion = 1`, `AddUserId` for GDPR, `Reconcile()`, and clean `OnSessionEnd` handling) and a centralized `EconomyService` with atomic `PurchaseItem` validation.
> Also write Lune unit tests for the pure economy/pricing rules and run `./scripts/check.sh`.

---

## Prompt 4 — Build Mobile-Ready Reactive UI + Game Feel (Slice 3)
> Use `roblox-ui-juice`. Build a code-first HUD and shop modal using **Vide** (or **Fusion**) with a shared `Theme.luau`.
> - Must scale cleanly on both 390×844 mobile phones and 1920×1080 desktops (`ResetOnSpawn = false`, `UIAspectRatioConstraint`, 48px+ touch targets).
> - Add 3 channels of juice to the core action (spring animation, pitch-varied SFX hook, and one-shot particle burst).

---

## Prompt 5 — Full Anti-Exploit & Performance Audit
> Audit every script in `src/` using `roblox-security-networking` and `luau-strict-craft`.
> Produce a severity-ranked findings table checking for:
> 1. Unvalidated `RemoteEvent` parameters (`NaN`, `inf`, negative quantities, missing ownership/distance/cooldown checks).
> 2. Deprecated Roblox APIs (`wait`, `BodyVelocity`, `Ray.new`, two-arg `Instance.new`).
> 3. Memory leaks (untracked connections on `PlayerAdded` / `CharacterAdded`).
> 4. Frame-budget hotspots inside `Heartbeat` / `RenderStepped`.
> Fix all Critical and High findings, then run `./scripts/check.sh`.

---

## Master Trigger Word — `VIBE PASS` (Creative Director & Polish Sweep)
Drop **`VIBE PASS`** into any prompt whenever you want the agent to step back and evaluate (or upgrade) the whole feel, look, and identity of your game across 6 pillars: **gameplay loop feel, theme cohesion, visuals/lighting/atmosphere, asset quality, gameplay VFX/SFX juice, and UI-to-world harmony**.

* **Audit + Action Plan only:**
  > `VIBE PASS`
* **Audit + Immediately Apply the Top Upgrades:**
  > `VIBE PASS APPLY`
* **Targeted Vibe Pass on a Concept or Specific System:**
  > `VIBE PASS` on my combat system and lobby — make the dark-fantasy atmosphere, attack telegraphs, hit feedback, and HUD feel like one cohesive studio game.

---

## Prompt 6 — Studio MCP Live Playtest & Visual Verification
> Use `roblox-studio-mcp`. Connect to my open Roblox Studio place:
> 1. Inspect `Workspace`, `ServerScriptService`, and `ReplicatedStorage` to confirm Rojo synced cleanly.
> 2. Start a playtest, wait 3 seconds, and read the Output log for any errors or warnings.
> 3. Capture a viewport screenshot to verify the HUD layout and 3D spawn alignment.
> 4. Stop playtest and report any issues to fix.
