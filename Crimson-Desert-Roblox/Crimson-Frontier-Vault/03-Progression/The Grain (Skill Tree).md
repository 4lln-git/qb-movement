# The Grain (Skill Tree)

The build-depth system, lore-named **the Grain**. Unlocked with **Grain Points** (separate
from stat points: 1/level + 1 every 10 levels → ~275 by 250; the full tree costs far more, so
you **commit** to a build and respec with **Solvent**).

## Three layers
- **A · The Core Grain** *(everyone)* — universal lines gated by level: **Roll** (+i-frames →
  roll-cancel → perfect-dodge refund), **Parry** (wider window → parry-heal → guard-break
  counter), **Execution** (bigger heal → kill-heal radius → low-HP damage), **Wind** (cheaper
  actions → faster regen), utility.
- **B · Your [[Oaths|Oath]] Branch** *(your Oath only — permanent, so it matters)* — the
  signature fantasy. Each branch has **2–3 keystones** = build-defining **trade-offs** (gift +
  price), and you can't take them all. *(This is where "create-your-own-style" lives now —
  customization **inside** your permanent Oath. See [[Reconciliation]].)*
- **C · Weapon Proficiency lines** *(small)* — a short passive line per weapon type
  ([[Weapons]]).

## Node types
Grain node (minor +stat) · Passive (mechanic tweak) · Ability (unlocks/upgrades a move) ·
**Keystone** (rare, build-defining trade-off).

## Anti-slop guardrails
Softcaps + hard caps (bounded power), cheap respec (no "ruined build" trap), keystones are
trade-offs not upgrades, small damage-per-point, **nothing ever sold for real money**.

Screen: see [[Screens|The Grain screen]]. Code: `SkillTreeConfig` + `SkillTreeService` + `StatsService` (see [[Architecture]]).

Related: [[The Six Grains]] · [[Oaths]] · [[Source Documents|SkillTree.md]].
