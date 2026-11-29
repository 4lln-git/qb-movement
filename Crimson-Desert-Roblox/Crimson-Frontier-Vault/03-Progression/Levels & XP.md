# Levels & XP

**Levels unlock access, mechanics, mastery, and cosmetics — NOT a vertical +damage ladder.**
There's a **PvP power softcap**, so a Lvl 250 can't stat-delete a Lvl 100; skill decides.
Think **Renown**, not a damage grind. Cap is **Level 250**.

## Tier map
| Levels | Tier | [[Regions|Region]] | About |
|---|---|---|---|
| 1–25 | The Waking | Hearthlands | Learn combat; roll (L2–3), Branding (L5), parry (L5), first Mastery. |
| 26–75 | The Witness | Rust Reach | Duel-law PvP, tower delving, Mastery III–V, faction rep. |
| 76–140 | The Reading | Drowned Verses | The descent, memory-tolls, Mastery VI–VIII, Soul Reaper/Verse Singer paths. |
| 141–220 | The Margin | The Unwritten | Endgame PvE/PvP, Mastery IX–X, creep-defense. |
| 221–250 | The Desk | Deep Unwritten | Prestige raids, the ultimate mystery, top titles. |

## Per-level rewards
- **Marrow Points** (stat points) + **Grain Points** (tree) — see [[The Six Grains]] /
  [[The Grain (Skill Tree)]].
- **Milestone unlocks:** roll (L2), Branding (L5), parry (L5), 2nd weapon slot (L15),
  Rust Reach (L26), Verses (L76), Unwritten (L141), Desk (L221)…
- **Oath Mastery ranks**, titles, cosmetics, afterimage/aura colors.

## XP curve (concrete, tune later)
`XPreq(L) = round(100 * L^1.5)` to go L→L+1. Cumulative ≈ `40 * L^2.5`. Intent: **1–50 fast**,
50–150 steady, 150–250 long-tail prestige. This exact formula is in
`Shared/Util/Formulas.luau` (see [[Architecture]]).

## How you gain XP (no battle pass, ever)
Combat (tier-scaled), **skill-weighted PvP** (beating higher levels = more; ganking low
levels ≈ zero — anti-toxicity), delving first-clears, discovery, and **Noon Contracts**
(rotating free bounties — the battle-pass *replacement*). **Fade-tax** on death ([[Death & the Fade]]).

Related: [[Combat Core]] · full detail in [[Source Documents|GDD.md §5]].
