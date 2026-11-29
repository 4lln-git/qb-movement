# Reconciliation

This session originally drafted a *lighter* version of Crimson Frontier (a frontier called
"the Marches," potions, freeform create-your-own styles). The user then recovered the
**real, more-developed spec** ([[Source Documents]]) and made it **canon**. This note
records how the two were merged.

## Kept (folded under the canon)
- **Phase 0 combat code** — already server-authoritative, matches the [[Architecture]]
  philosophy. Needs its folders renamed to the spec's layout + the potion swapped (below).
  See [[Phase 0 Slice]].
- **UI mockup *layouts*** — map / HUD / skill-tree / character-sheet / stance-editor. The
  shapes are reusable; they get **re-labeled** to Oaths / the Six Grains / the Grain tree.
  See [[Screens]].
- **Foresight** → folded into the **[[Oaths|Shadow Weaver]]** Oath ("read one beat ahead").
  Its exploit-safe client-only telegraph is Shadow Weaver's signature feel.

## Changed / dropped (conflicted with canon)
- **"The Marches"** and its regions → replaced by the canon **[[Regions]]** (Hearthlands,
  Rust Reach, Drowned Verses, the Unwritten, the Desk).
- **Freeform "create-your-own style"** → replaced by **permanent [[Oaths]]** + customization
  *inside* your Oath via [[The Grain (Skill Tree)]]. The "stance editor" becomes an Oath
  moveset/loadout screen, not a cross-everything builder.
- **Potions / quick-slot healing** → removed. Healing is **execution-only** (parry-heal,
  kill-heal, low-HP execution) — see [[Combat Core]].
- **Attributes STR/AGI/VIT/WIT/ATT/PRE** → replaced by the **[[The Six Grains]]**.
- **"Signature Abilities" roster, the Grieving Behemoth, Corvain Vael, the Ashen Company** →
  dropped; their good ideas live on as Oath keystones / Grain nodes, canon enemies
  (Smudges, Redlings, the Margin), and canon factions.
- **Claude-NPC proxy** — still technically valid, but not in the canon scope; parked.

Related: [[Crimson Frontier]] · [[Source Documents]]
