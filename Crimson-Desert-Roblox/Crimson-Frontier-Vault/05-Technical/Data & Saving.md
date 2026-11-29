# Data & Saving

**ProfileStore** (session-locked profiles) is the spine — one player can't be edited from two
servers, so no item/XP duplication.

## What persists
- **Level & XP** ([[Levels & XP]]), **Six Grains** allocation ([[The Six Grains]]).
- **Oath** + Mastery ranks ([[Oaths]]) — remember: Oath is **permanent**, so it's written once and
  guarded.
- **Grain tree** allocation ([[The Grain (Skill Tree)]]) + respec tokens (**Solvent**).
- **Currencies:** Echoes (soft), Inkglass (premium, cosmetics-only — [[Monetization]]).
- Faction rep ([[Factions]]), region unlocks, cosmetics owned, titles.
- **Fade state** — death count / what the last Fade cost ([[Death & the Fade]]).

## Rules
- **Server writes only.** Client never sets its own stats/currency.
- **Validate before write** — every change checks caps (stat 100, level 250) and legality.
- **Session lock** on join, release on leave; autosave on an interval + on key events (level-up,
  purchase, Fade).
- **Default profile** = a Lvl 1 Blank with points pre-placed ([[The Blank]]).
- **Migrations** versioned — a `DataVersion` field so schema changes don't wipe players.

## Permanence & the Fade
The Fade is a **rollback of progress**, not a profile wipe — it edits the saved profile
(XP/levels lost, items dropped) under the same session lock. Permadeath is a *design* feeling
delivered through *data*, carefully, so a bug can never nuke a save.

Related: [[Architecture]] · [[Death & the Fade]] · [[Source Documents|Architecture.md §3]].
