# Crimson Frontier — Roadmap

**What it is:** a dark-fantasy action-RPG for Roblox. A mix of **Crimson Desert**
(grounded, weighty, physical melee; a gritty frontier world) and **Shangri-La
Frontier** (skill-expressive action-RPG, god-tier *boss hunts*, exploration and
discovery). The hook is **hunting named colossi across a lawless frontier with
real, stamina-driven combat** — not the shallow click-to-swing of most Roblox
games.

Setting: the **Marches**, a bleeding borderland of iron, sand, and old sorcery.
You play a sellsword of the **Ashen Company**.

---

## Design pillars (what makes it feel new)
1. **Combat has weight and cost.** Stamina gates everything; spamming gets you
   killed. Dodge, parry, and stagger matter. (See `COMBAT.md`.)
2. **Bosses are events, not HP sponges.** Telegraphed, multi-phase colossus
   hunts with weak points — soloable but built for co-op.
3. **A world worth exploring.** Fog-of-war map, fast-travel camps, discoveries.
4. **Living NPCs & quests.** Claude drives in-character dialogue and a dynamic
   game-master (already scaffolded in `backend/` + `src/`).
5. **One cohesive look.** The iron-and-vellum, crimson/ember UI (see `UI/`).

---

## Phases (each ends with something playable)

### Phase 0 — Vertical slice *(prove the loop)*
- One small grey-box region (from `TerrainBlockout.lua`).
- One weapon (greatsword), basic light/heavy attack, dodge, stamina bar.
- One dummy enemy you can kill.
- One NPC you can talk to (Claude dialogue — already built).
- **Done when:** you can walk in, fight a dummy, and talk to an NPC.

### Phase 1 — Core combat
- Full stamina/combo/dodge/parry/stagger system, server-authoritative.
- Target lock-on. Hit feedback (hitstop, camera shake, VFX/SFX).
- 2–3 weapon classes (greatsword, sword+shield, fists).
- HUD wired to real values (orbs, ability bar from the UI bible).

### Phase 2 — First boss hunt
- The **Grieving Behemoth**: telegraphs, phases, weak points.
- Bestiary/codex entry unlocks on study (ties weaknesses to combat).
- Loot drop on kill.

### Phase 3 — World & quests
- 3 regions, fast-travel camps, fog-of-war, the interactive map.
- Quest journal + Claude game-master generating contracts dynamically.

### Phase 4 — Progression
- Technique tree, character sheet, inventory/equipment, the Forge (crafting).
- Rarity-tiered gear.

### Phase 5 — Multiplayer, polish, launch
- Co-op boss hunts (party of up to ~4).
- Settings, death/respawn, vendor, gamepass/store.
- Moderation on player-facing Claude text; rate limits; perf pass.
- Mobile touch controls + HUD scaling (Roblox is mobile-heavy).

---

## Tech layout
```
Crimson-Desert-Roblox/
├── UI/            interface (bible + interactive map)
├── src/           Luau: combat, terrain, Claude client, NPC server
├── backend/       Cloudflare Worker proxy for Claude
└── docs/          ROADMAP.md (this), COMBAT.md
```
- **Server-authoritative** for all combat and loot (anti-cheat). Clients predict
  for responsiveness; the server decides what actually happened.
- Recommended tooling later: **Rojo** (sync Studio ↔ this repo so these files
  are the source of truth) — worth adding once Phase 1 code grows.

---

## Reference material (from your links)
- **Roblox/creator-docs** — the official docs; our source of truth for APIs.
- The cookbooks / templates / map-scripts — pattern references. We'll borrow
  patterns, not copy wholesale, so the game stays ours.

## Honest scope note
This is a large game. The phases are ordered so you always have something that
runs. Build Phase 0 fully before widening — a thin slice that *works* beats a
wide slice that doesn't.
