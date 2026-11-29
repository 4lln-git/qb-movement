# CRIMSON FRONTIER — Skill Tree & Stats System
*Adds RPG build depth (Deepwoken/Blox-Fruits style) WITHOUT going pay-to-win or grind-slop.*

---

## 0. THE THREE GUARDRAILS (read first)
Adding stats + a tree is a real pivot from "pure skill." These three rules keep it from
wrecking the game's identity:
1. **Stat softcaps** — points give diminishing returns past a threshold + a hard cap per stat.
   A level 250 can't just stat-delete a level 100; the gap is bounded and skill still decides fights.
2. **Cheap in-game respec** — reset your build with **Solvent** (bought with Echoes, the *soft*
   currency — NEVER real money). Experimenting is free-ish, so builds aren't a trap.
3. **Keystones are trade-offs, not upgrades** — the build-defining nodes give AND take.
   Depth comes from *choice*, not from stacking bigger numbers.

**Lore frame:** the tree is **the Grain** — how the Crimson "set" your redrawn soul. Each node
is a place the ink dried into you. Respec = **Solvent** dissolves the ink so it can re-set.

---

## 1. STATS — "The Six Grains"
Six core attributes. You allocate **Marrow Points** each level. Themed to the lore.

| Stat | In-world name | What it governs |
|---|---|---|
| **Vitality** | Marrow | Max HP, and how much execution-heals restore |
| **Stamina** | Wind | Stamina pool size + regen rate |
| **Might** | Weight | Melee damage + poise/hyper-armor resistance |
| **Focus** | Sight | Ranged/magic damage + projectile speed |
| **Finesse** | Quick | Attack speed, roll efficiency (cheaper/farther), crit chance |
| **Resolve** | Set | Damage resistance, parry window size, status resistance |

### Point economy
- **Marrow Points per level:** 2. Over levels 1–250 that's ~500 points.
- **Per-stat hard cap:** 100. **Total is deliberately less than 6×100** — you physically
  cannot max everything (500 < 600), so builds stay distinct. Late levels = refining, not "maxing all."
- **Softcap:** each point past **70** in a stat gives ~half value; past **90**, ~quarter.
  (Concretely: full value 1–70, 0.5× for 71–90, 0.25× for 91–100.) This is the PvP equalizer.
- **Starting spread:** everyone starts with a few points pre-placed so level-1s aren't helpless.

### What a point is "worth" (tune in StatsConfig)
- Vitality: +2 max HP/pt (softcapped) → ~100 base to ~230 at 70.
- Stamina: +1 pool & small regen/pt.
- Might/Focus: +~0.8% relevant damage/pt (softcapped) — modest, so gear/skill matter more than raw stat.
- Finesse: +attack speed & roll refund; crit chance ramps.
- Resolve: +% damage reduction (softcapped hard — no invincibility builds) + parry-window ms.

> **Design note:** damage stats are intentionally *gentle* (<1%/pt). This is what keeps PvP
> about reads and spacing, not about who out-grinded whom. The stat system adds **identity**
> (a Might/Resolve bruiser feels different from a Finesse/Focus skirmisher), not a power ladder.

---

## 2. THE SKILL TREE — "The Grain"
Three layers of nodes, unlocked with **Grain Points** (separate currency from stat points).

### Grain Point economy
- **1 Grain Point per level** + **a bonus point every 10 levels** → ~275 points by 250.
- The full tree costs **far more** than 275 → you commit to a build. Respec with Solvent.

### Layer A — The Core Grain (everyone)
Universal foundational nodes, gated by level. Examples:
- **Roll line:** +i-frame duration → roll-cancel attacks → dodge-into-sprint → perfect-dodge refund.
- **Parry line:** wider window → parry-heal → guard-break counter.
- **Execution line:** bigger execution-heal → kill-heal radius → low-HP damage bonus.
- **Wind line:** cheaper actions → faster regen → sprint-attack.
- **Utility:** faster inkglass mining, deep-dive breath, mount handling.

### Layer B — Your Oath Branch (unlocked at the Branding)
You get the deep branch for **your** Oath only (permanent = it matters). This is where the
signature fantasy lives. Example — **Blade Phantom branch:**
- Afterimage count +1 → afterimages taunt enemies → mark-detonation radius → dash-chain (2 dashes)
- → **KEYSTONE: "Ten Thousand Selves"** — dashes leave a real damaging clone, BUT your own max HP drops 15%.

Each Oath branch has **2–3 keystones** = build-defining trade-off choices. You can't take all.

### Layer C — Weapon Proficiency lines (small)
A short passive line per weapon *type* you use (sword, greatsword, dagger, spear, bow, catalyst).
Light bonuses (combo extenders, reload/draw speed). Encourages committing to a weapon, not swapping constantly.

### Node types
| Type | Effect | Rarity |
|---|---|---|
| **Grain node** | Minor +stat (small, flat) | common |
| **Passive node** | Mechanic tweak (+i-frame ms, −stamina cost) | common |
| **Ability node** | Unlocks/upgrades an actual move | uncommon |
| **Keystone** | Build-defining trade-off (gift + price) | rare, limited |

---

## 3. THE SCREEN — "The Grain" (menu)
One screen, two halves (see the mockup I rendered in chat):
- **Left panel — The Six Grains:** six stat rows with current value, a `+`/`−` allocator,
  Marrow Points remaining, and a live **Derived Stats** readout (HP, DPS estimate, roll cost, parry ms).
- **Right panel — The Grain web:** Core Grain in the center, your Oath branch radiating out,
  weapon lines along the bottom. Nodes show locked/available/owned states; keystones are highlighted.
- **Footer:** Grain Points remaining · **Respec (Solvent ×N)** button · build code (share your build).

---

## 4. HOW IT PLUGS INTO WHAT YOU'VE BUILT

### 4.1 PlayerData additions (Shared/Util/Types.luau)
```lua
stats: {          -- allocated points per stat (0..100 each)
    vitality: number, stamina: number, might: number,
    focus: number, finesse: number, resolve: number,
},
statPoints: number,     -- unspent Marrow Points
grainPoints: number,    -- unspent Grain Points
nodes: { [string]: boolean },   -- owned skill-tree node ids
```
> Replaces the old single `attunement` field with `statPoints` + `grainPoints`.

### 4.2 New config files (Shared/Config/)
- **StatsConfig.luau** — per-point increments, the softcap curve (70/90 thresholds), hard cap 100,
  points-per-level (2), starting spread.
- **SkillTreeConfig.luau** — the node graph: `{ id, layer, requires = {ids}, cost, type, effect }`.
  Data-driven, so you edit the tree without touching logic.

### 4.3 New services (server/Services/)
- **StatsService.luau** — `AllocateStat(player, stat)` (validates points + cap), computes
  **derived stats** from allocation (applies the softcap curve), applies them to the character
  (MaxHealth, WalkSpeed) and feeds CombatService's damage math.
- **SkillTreeService.luau** — `UnlockNode(player, nodeId)` (checks prereqs + Grain Points),
  `Respec(player)` (spends Solvent, refunds points), applies node effects.

### 4.4 Touch points in existing code
- **Formulas.ComputeDamage** — add `mightMod`/`focusMod` from derived stats.
- **OathService.ApplyToCharacter** — combine Oath modifiers *with* derived stats for final HP/speed.
- **ProgressionService** — on level-up, grant `statPoints += 2` and `grainPoints += 1` (+milestone bonus).
- **CombatService** — pull attack speed / roll cost / parry window from derived stats.
- **New remotes:** `RequestAllocateStat`, `RequestUnlockNode`, `RequestRespec` (all server-validated).

### 4.5 Client
- **New UI:** `client/UI/GrainScreen.luau` (the stats + tree menu; open with **K** or **P**).
- HUD gains a small "unspent points" pip so players know to open it.

---

## 5. STAYING FAIR (the anti-slop checklist)
- ✅ Softcaps + hard caps → bounded power gap → PvP stays skill-first.
- ✅ Respec with soft currency → no "ruined my build, must re-grind" trap.
- ✅ Keystones are trade-offs → build *diversity*, not a power ladder.
- ✅ Damage-per-point is small → gear/skill/reads dominate, stats flavor.
- ✅ Nothing here is ever for sale for real money. Points come from PLAY only.
- ⚠️ Honest cost: this DOES add grind and a balance surface you must maintain. Budget balance
  patches. The payoff is build identity + theorycrafting + long-tail retention (why Deepwoken/PoE hook people).

---

## 6. WHAT I NEED FROM YOU TO BUILD IT
Nothing blocking — I can generate `StatsConfig`, `SkillTreeConfig`, `StatsService`,
`SkillTreeService`, the new remotes, the PlayerData changes, and a starter `GrainScreen` UI
as real `.luau` files that drop into your existing `src/` skeleton. Say go and I'll write them.
