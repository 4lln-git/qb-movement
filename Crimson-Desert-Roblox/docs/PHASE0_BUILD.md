# Phase 0 — Build & Play Guide

A working combat slice: stamina bar, light/heavy greatsword swings with a real
server-validated hitbox, a dodge roll, a potion quick-slot, and a training dummy
that takes damage and dies. Two ways to get it into Roblox Studio — pick one.

**Controls:** `LMB` light · `RMB` heavy · `Q` dodge · `R` potion (on-screen buttons on mobile).

---

## Option A — Manual placement (no tools, most reliable)
Open Studio on a new **Baseplate**. Create these objects and paste in the matching
file's contents. (In Studio: right-click a service → Insert Object.)

| Create this object | Inside | Name it | Paste from |
|---|---|---|---|
| **Folder** | ReplicatedStorage | `Shared` | — |
| ModuleScript | ReplicatedStorage/Shared | `CombatConfig` | `src/shared/CombatConfig.lua` |
| ModuleScript | ReplicatedStorage/Shared | `WeaponDefs` | `src/shared/WeaponDefs.lua` |
| Script | ServerScriptService | `CombatService` | `src/server/CombatService.server.lua` |
| Script | ServerScriptService | `DummySpawner` | `src/server/DummySpawner.server.lua` |
| LocalScript | StarterPlayer → StarterPlayerScripts | `CombatController` | `src/client/CombatController.client.lua` |
| LocalScript | StarterPlayer → StarterPlayerScripts | `CombatHUD` | `src/client/CombatHUD.client.lua` |

Then press **Play**. Walk to the dummy (spawns at roughly `0, 6, -25`), click to
swing, and watch its health bar drop. Your stamina bar drains as you attack and
refills when you pause; empty it and you're briefly **winded**. Press `R` to heal.

> Names matter — the scripts look each other up by these exact names.

## Option B — Rojo (recommended once you're iterating)
Rojo syncs these files straight into Studio, so this repo stays the source of truth.
```bash
# install once
aftman add rojo-rbx/rojo   # or: cargo install rojo / see rojo.space
# from the Crimson-Desert-Roblox folder:
rojo serve
```
Then in Studio install the **Rojo** plugin → Connect. `default.project.json` maps:
- `src/shared`  → ReplicatedStorage/Shared
- `src/server`  → ServerScriptService
- `src/client`  → StarterPlayer/StarterPlayerScripts

Press Play. Edit a file here, it live-updates in Studio.

---

## What to look for (the loop is working if…)
- The **dummy's health bar** drops when you swing near it, and it dies + respawns.
- **Light vs heavy** feel different (heavy hits harder, costs more, is slower).
- The **stamina bar** drains on each action and refills after a short pause.
- Spamming until stamina hits 0 **locks you out** for ~1s (winded) — stamina matters.
- `R` **heals** and the potion count ticks down from 5.

## Notes & next steps
- **No HTTP needed for combat.** (The Claude NPC scripts in `src/` are separate and
  do need "Allow HTTP Requests" — not required for this slice.)
- If you ran `TerrainBlockout.lua`, the dummy's spawn point might sit inside a hill —
  change `SPAWN_POS` at the top of `DummySpawner` to open ground.
- The dummy is **passive** in Phase 0 (it doesn't fight back). That's intentional —
  this slice proves *your* attacks, stamina, and the server hitbox. Enemy attacks,
  dodgenge/parry payoff, animations, and the first boss come in **Phase 1–2**
  (`docs/COMBAT.md`).
- All combat is **server-authoritative**: the client only sends intent; the server
  checks stamina/cooldown and runs the hitbox. Nothing here can be exploited by a
  modified client.
