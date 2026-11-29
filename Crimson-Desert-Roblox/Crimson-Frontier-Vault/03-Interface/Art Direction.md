# Art Direction

**The official look (locked).** Warm, hand-drawn illustrated **cartography** for maps;
dark **wood-and-iron** frames; **crimson banner** headers; aged-**parchment** panels;
engraved serif display type + clean body; gold/ember + crimson accents.

Reference mockups (generated from our design brief, in `_attachments/`):

![[map-the-marches.png]]
*World map — the committed direction ("polished warm map").*

![[map-style-variants.png]]
*Alternate map moods we rejected in favor of the warm one.*

![[hud-combat.png]]
*Combat HUD / style target (concept art — real Roblox fidelity differs).*

![[stance-editor.png]]
*Stance Editor.*

![[character-sheet.png]]
*Character Sheet.*

## Marker language (from the map)
Objective = red diamond · Camp = fire · Boss = skull · Side quest = flag · Discovery = star.

## Canon names (our lore wins — relabel the art)
The mockups used ChatGPT's placeholder names. Our canon ([[The Marches]]) is official;
translate like this when producing final art:

| Art label (mockup) | Our canon |
|---|---|
| The Cinderbreak / Mesagrave Badlands | **The Scorched Reach** |
| The Greenhold / The Basin | **Kholish Basin** |
| The Nailbacks / Redstone Peaks | **Vetr's Teeth** |
| Rowan Vale, "Roadwarden" | **Corvain Vael**, Ashen Company sellsword |
| Longsword / Axe / Spear | **Fists / Greatsword / Sword & Shield / Bow / Sorcery** |
| Ashbrow (boss) | **Grieving Behemoth** (the stag-golem is reference art for a colossus) |
| resistances Fire/Frost/Storm/Rot | **Fire / Frost / Poison / Shadow / Bleed** |

"The Hinge" (a fortified central crossing) is a nice addition we can keep as flavor.

## Production pipeline (mockup → Roblox asset)
These are **concept art, not game-ready UI.** To get the map in-game:
1. Produce a **final high-res illustrated map** of *our* named regions (commission an artist
   or generate a clean final).
2. Upload it as a Roblox **image/decal**; display it as an `ImageLabel` in a `ScreenGui`.
3. Build the **frame, markers, legend, and side panel** as real UI over the image.
Panels use 9-slice iron frames; markers and icons are small image assets.

Related: [[Screens]] · [[HUD & Quick-Actions]].
