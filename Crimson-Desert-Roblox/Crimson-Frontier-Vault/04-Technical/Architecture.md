# Architecture

**Golden rule: the server is the referee.** The client sends *intent* ("I pressed light
attack"); the **server** validates stamina/cooldown and runs the hitbox. Never let the
client report "I hit for X" — that's how Roblox games get exploited.

## Per-attack pipeline
1. **Client** plays the swing animation immediately (responsiveness) and fires a
   `RemoteEvent` with the action.
2. **Server** checks cooldown + stamina; if valid, spawns the **hitbox** and resolves hits
   (raycast / `GetPartBoundsInBox`, **not** `.Touched`).
3. **Server** applies damage, updates stamina/poise, replicates results (hitstop, VFX).

## Patterns
- **State machine** per character: Idle / Attacking / Dodging(i-frames) / Blocking /
  Staggered / Winded.
- **[[Foresight]] & client-only effects:** `FireClient(player)` — never `FireAllClients`.
- **Fighting Styles / abilities:** server checks you *own* each move before executing
  ([[Fighting Styles]], [[Signature Abilities]]).

## Project layout
```
Crimson-Desert-Roblox/
├── UI/            interface mockups (bible, map, stance, tree, sheet)
├── src/shared     ModuleScripts → ReplicatedStorage/Shared
├── src/server     Scripts → ServerScriptService
├── src/client     LocalScripts → StarterPlayerScripts
├── backend/       Cloudflare Worker for [[Claude NPCs]]
├── docs/          design docs + reference art
└── Crimson-Frontier-Vault/  this Obsidian vault
```
Tooling: **Rojo** syncs `src/` into Studio (`default.project.json`). See [[Phase 0 Slice]].
