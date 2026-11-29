# Phase 0 Slice

The **playable combat proof** — built and working. It proves the server-authoritative loop
([[Architecture]]) feels good before any content is layered on. Lives in
`Crimson-Desert-Roblox/src/`.

## What's in it
- **`shared/CombatConfig.lua`** — MaxStamina 100, regen, Dodge, Potion tables (tunables).
- **`shared/WeaponDefs.lua`** — Greatsword light/heavy: damage, staminaCost, windup, cooldown,
  hitbox size.
- **`server/CombatService.server.lua`** — the referee: builds `ReplicatedStorage/Remotes`
  (Combat/Potion/Feedback), per-player state, Heartbeat stamina regen, validates every intent,
  runs the hitbox with `GetPartBoundsInBox`, applies damage.
- **`server/DummySpawner.server.lua`** — 200HP training dummy with health bar, dies & respawns.
- **`client/CombatController.client.lua`** — LMB light / RMB heavy / Q dodge / R potion; dodge
  impulse via `AssemblyLinearVelocity`; camera FOV punch; mobile buttons via ContextActionService.
- **`client/CombatHUD.client.lua`** — Vitae / Stamina bars + potion slot, RenderStepped, reads
  `player:GetAttribute("Stamina")`.
- **`default.project.json`** — Rojo map.

## Canon migration to-dos (tracked in [[Reconciliation]])
- [ ] Re-theme to the `src/shared|server|client|net` layout ([[Architecture]]).
- [ ] Swap the **potion** for **execution-heal** — healing is earned by finishing enemies
      ([[Combat Core]]), not from a pouch.
- [ ] Rename vocabulary to canon (Vitae stays; map "stance" → [[Oaths|Oath]]).
- [ ] Add a stamina-true **roll** (i-frames) matching [[Combat Core]].

## How to run
Open in Roblox Studio via Rojo (`rojo serve`, connect the Studio plugin). The dummy spawns at
`Vector3.new(0,6,-25)`; hit it to feel the loop.

Related: [[Combat Core]] · [[Architecture]] · [[Roadmap]].
