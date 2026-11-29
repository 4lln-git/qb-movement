# Crimson Frontier — Project Brief

## Pitch
A skill-based hybrid-combat action RPG on Roblox. Inspired by Crimson Desert (weighty
cinematic combat) + Shangri-La Frontier (permanent fighting styles, mechanics-as-lore).
The hook players are literally asking for: **melee + ranged + magic in one fluid system,
no pay-to-win, no 500-hour grind.**

## Core design pillars (non-negotiable)
1. **Skill > stats.** Levels unlock MECHANICS, not damage numbers. No stat grinding, no P2W shop (cosmetics only).
2. **Multiple defensive options** — parry, dodge/roll, block, counter. Parry is ONE choice, not THE choice.
3. **Weapon-agnostic styles.** Your combat STYLE modifies how you use any weapon.
4. **Permanent style choice** at Level 2 (creates replay value / alts).

## Progression (mechanic unlocks, not stats)
- Lvl 1: basic light/heavy attacks
- Lvl 2: **Roll dodge (i-frames)** + choose permanent Combat Style
- Lvl 3: charged attacks
- Lvl 5: parry
- Lvl 10: style Ultimate
Leveling should be FAST (~1–2 hrs to cap). Kill enemies → EXP → unlock.

## Combat systems
- **Stamina** gates attacks/rolls/sprint (regen after short delay).
- **Charged heavy attacks** (hold input, camera shake + hitstop on landing).
- **Roll with i-frames** (invincible during dodge window, cooldown bar).
- **Healing = execution only** (no potions): parry heal, kill heal, low-HP execution heal.
- **Visual feedback over numbers** (stagger, color shift, screen flash).

## Fighting styles (pick 3 for MVP — each is melee + ranged/magic hybrid)
- **Blade Phantom** — fast; dash afterimages; summon phantom blades (ult).
- **Earth Breaker** — heavy; shockwave slams (ranged AoE); hyper armor; can't roll far.
- **Shadow Weaver** — trickster; shadow shurikens (ranged); bigger parry window, punished on whiff.
Each style = buffs + debuffs so choice matters.

## MVP scope (buildable in ~3 months, 2 hrs/day)
Month 1: player setup, stamina, attacks, roll+i-frames, basic enemy AI, EXP/leveling.
Month 2: style selection UI, 3 styles, one boss with phases.
Month 3: simple territory map (press M, click regions), polish (UI/SFX/effects), launch + weekly updates.

## Explicitly CUT for now
Full 4X strategy, army/resource management, dragons, PvP matchmaking, crafting, hundreds of enemies.

## Tech
- Engine: **Roblox Studio** (Luau).
- Structure: Workspace/{Enemies, MapRegions, SpawnPoints}; ServerScriptService/GameSystems;
  StarterPlayer/StarterPlayerScripts (LocalScripts); ReplicatedStorage/EnemyTemplates.
- Important correctness note: damage, EXP, enemy AI, and style ownership must be handled
  SERVER-SIDE (Scripts in ServerScriptService), not in LocalScripts, or it's exploitable/won't
  save. The earlier prototype scripts put too much on the client — rebuild the authoritative
  logic on the server with RemoteEvents.

## First build task
Start with the "fighting core": a training dummy + roll (i-frames working) + one style tested
with two different weapons. Make it FEEL good before building any world.
