# Fighting Styles

**Create your own fighting style.** Not a menu pick — it's built: moves you *found* →
chose to *unlock* → chained *your* way → named → equipped. Composed from a defined move
library and **validated server-side** (see [[Architecture]]).

```
Moves (blocks) → LEARN → UNLOCK on the tree → COMPOSE into combos
  → group into a named STANCE → add signature traits → optionally SHARE
```

## Core (build first)
- **Move library** — every move is a data block (input, stamina, timing, poise, Focus).
- **[[Weapons & Skill Trees|Technique tree]]** — which blocks you own = your style's DNA.
- **Combo authoring** — chain owned moves into a **named combo**; last move = finisher.
- **Stances / loadouts** — weapon + combos + techniques, named and swappable.

## Enrichment
- **Learning & discovery** — earn moves from masters, bosses, scrolls.
- **Signature traits** — a playstyle lean + a hit-effect color.

## Stretch
- **Sharing** — export a style as a scroll/code; others import it (a *recipe*, not a cheat —
  it only arranges moves the importer already unlocked).

## Rules
Styles are composed from a defined library (not typed from nothing), and the server checks
you own every move in a chain on every use.

Mockup: see [[Screens|Stance Editor]]. Related: [[Combat System]] · [[Ultimates]].
