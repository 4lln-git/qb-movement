# Phase 0 Slice

The first **playable** build — proves the combat loop end to end. ✅ Done.

## What's in it
- **Stamina bar**, light/heavy **greatsword** swings with a real **server-validated hitbox**,
  a **dodge** roll, a **potion** quick-slot, and a **training dummy** that takes damage,
  dies, and respawns.
- HUD (Vitae/Stamina + potion slot) in-palette; mobile on-screen buttons.

## Files (`src/`)
- `shared/CombatConfig`, `shared/WeaponDefs` — tuning + greatsword moveset.
- `server/CombatService` — the referee (validate, hitbox, damage, stamina, potion).
- `server/DummySpawner` — the training dummy.
- `client/CombatController` — input (LMB/RMB/Q/R), dodge impulse, camera punch.
- `client/CombatHUD` — bars + potion slot.

## Play it
See `docs/PHASE0_BUILD.md` — manual placement (make 7 objects, paste the files) or **Rojo**
(`default.project.json`). On phone: build + **publish** on PC, then open the Roblox app.

## Controls
`LMB` light · `RMB` heavy · `Q` dodge · `R` potion (on-screen buttons on mobile).

The dummy is **passive** in Phase 0 on purpose — enemy attacks, dodge/parry payoff,
animations, and the first boss are Phase 1–2 ([[Roadmap]], [[Combat System]]).

Related: [[Architecture]] · [[Roadmap]].
