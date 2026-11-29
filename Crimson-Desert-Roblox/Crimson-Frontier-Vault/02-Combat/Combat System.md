# Combat System

The thing that must feel *new*: **stamina-driven, weighty, read-based** combat.
*Every swing, dodge, and block spends stamina; winning is reading the enemy and managing
your bar, not mashing.*

## Resources (the HUD orbs)
- **Vitae** (health) · **Stamina** (attacks/dodge/block/sprint) · **Focus** (techniques/sorcery)
- **Stamina is the core knob.** Hit 0 → **winded** (stagger, ~1s locked out). This removes
  button-mashing. See [[HUD & Quick-Actions]].

## The core loop (the "read")
`approach → bait an attack → dodge/parry → punish the recovery → reset spacing`
- **Dodge:** short i-frames, costs stamina, repositions.
- **Block:** cheap, chip damage, drains stamina on hit.
- **Parry (perfect-guard):** tiny window → negates damage, builds enemy **stagger**, refunds Focus.

## Poise & Stagger
Heavy hits + parries fill the enemy's stagger meter → **STAGGER** → open to a **riposte**
(big damage). You have poise too; getting hit mid-combo can break it.

## Attacks
- **Light (LMB)** fast, chains into strings. **Heavy (RMB)** slow, high damage + poise.
- Combos are **timing windows**, not macros.
- **Lock-on** soft-targets the nearest enemy.

## Connected systems
[[Weapons & Skill Trees]] (movesets) · [[Fighting Styles]] (author combos) ·
[[Ultimates]] · [[Foresight]] · [[Signature Abilities]] · [[Architecture|server-authoritative build]].
