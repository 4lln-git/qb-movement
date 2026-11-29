# Screens

The HUD and menus. Design rule from the spec: the UI is **diegetic-ish** — it reads as part of
the frontier (ink, paper, brands), never a generic game overlay — and stays **readable mid-fight**
so you never stop combat to manage menus. See [[Art Direction]].

## Combat HUD (always on)
- **Vitae** (HP) + **Stamina** (Wind) bars — bottom-left, the one thing always legible.
- **Potion/Execution** prompt, **Oath cooldowns**, **target poise**, **Foresight tell**
  (Shadow Weaver only) — a brief ghost of the enemy's next move ([[Oaths]]).
- Minimal by default; detail fades in only when relevant.

## Menu screens (mockups built — to re-label to canon)
| Screen | Shows | Status |
|---|---|---|
| **The Grain** (skill tree) | [[The Grain (Skill Tree)]] nodes/keystones | mockup in `UI/skill-tree.html` |
| **Character Sheet** | [[The Six Grains]], Oath, Mastery, gear | mockup in `UI/character-sheet.html` |
| **Oath / Stance editor** | Oath branch + loadout | mockup in `UI/stance-editor.html` |
| **World Map** | [[Regions]] | mockup in `UI/world-map.html` |
| **UI Bible** | all screens, one page | `UI/index.html` |

> These were built earlier this chat under the lighter "Marches" vocabulary. **To-do:** re-label
> to Oaths / Six Grains / the Grain (see [[Reconciliation]]). The layouts hold; only the words change.

Related: [[Art Direction]] · [[Combat Core]] · [[Source Documents|GDD.md §7]].
