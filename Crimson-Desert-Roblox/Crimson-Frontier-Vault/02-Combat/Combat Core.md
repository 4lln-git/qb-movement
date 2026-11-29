# Combat Core

Universal mechanics everyone has. **Skill > stats** — levels unlock *mechanics*, not damage
numbers. Server-authoritative (see [[Architecture]]).

## Mechanics
- **Stamina** — gates rolls, sprints, heavy/special attacks. Regens after a short delay.
- **Roll dodge + i-frames** (Q, ~Lvl 2–3) — invincible ~0.4s, then cooldown, costs stamina.
- **Light attack** (M1) — fast, low stamina. **Charged heavy** (hold M1) — camera shake +
  hitstop on landing.
- **Parry** (~Lvl 5) — timing-based, **one defensive choice, not the only one** (dodge /
  block / counter all valid).
- **Weapon weight** — dagger (fast) → greatsword (slow, shockwave); weight changes movement
  and feel. See [[Weapons]].
- **Weapon-agnostic styles** — your [[Oaths|Oath]] modifies how *any* weapon behaves.

## Healing = execution, not potions
**No potions.** You heal from **perfect parries, kills, and low-HP executions**. This keeps
fights aggressive and skillful. *(Note: the [[Phase 0 Slice]] code still has a placeholder
potion slot — to be swapped for execution-heal.)*

## Visual feedback over numbers
Stagger, color-shift, screen flash. Damage numbers optional/toggle.

## Progression of unlocks
Lvl 1 light/heavy → Lvl 2 roll + **Branding** (choose Oath) → Lvl 3 charged → Lvl 5 parry →
Lvl 10 Oath ultimate. Leveling is **fast** early (hook them). See [[Levels & XP]].

Related: [[Oaths]] · [[The Grain (Skill Tree)]] · full detail in [[Source Documents|GDD.md §4 / Brief.md]].
