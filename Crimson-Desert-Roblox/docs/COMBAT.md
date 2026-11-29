# Crimson Frontier — Combat System Design

The combat is the thing that must feel *new*. Most Roblox combat is click-to-swing
with no cost and no timing. Ours is **stamina-driven, weighty, and read-based** —
Crimson Desert's physicality crossed with Shangri-La Frontier's skill-expressive
boss hunts.

> One-line pitch: *every swing, dodge, and block spends stamina; winning is about
> reading the enemy and managing your bar, not mashing.*

---

## 1. Resources (match the HUD orbs)
| Resource | Color | Drains on | Refills |
|---|---|---|---|
| **Vitae** (HP) | crimson | taking damage | potions, rest at camp |
| **Stamina** | amber | attacking, dodging, sprinting, blocking | fast, when idle a moment |
| **Focus** | steel-blue | techniques & sorcery | landing hits, parries |

**Stamina is the core knob.** If it hits zero you're *winded* — stagger animation,
can't act for ~1s. This single rule removes button-mashing and makes spacing matter.

Suggested starting values (tune later): Stamina 100, light attack 15, heavy 30,
dodge 25, sprint 10/s, block-hit 20. Regen 20/s after a 1s delay, paused while
attacking.

---

## 2. The core loop (the "read")
```
approach → bait an attack → dodge/parry it → punish during recovery → reset spacing
```
Enemies telegraph; you answer. Three defensive options, each a different risk:
- **Dodge (roll):** short i-frames (~0.3s), costs stamina, repositions. Safe, low reward.
- **Block:** cheap, chip damage through it, drains stamina on hit; hold is not free.
- **Parry (perfect-guard):** tiny timing window just before impact → negates damage,
  builds enemy **stagger** fast, refunds Focus. High risk, high reward.

## 3. Poise & Stagger (why heavy hits matter)
Both players and enemies have a hidden **poise/stagger meter**.
- Heavy attacks and parries fill the *enemy's* stagger bar.
- When it fills → **STAGGER**: enemy is stunned, open to a **critical/riposte** (big damage).
- Players have poise too: getting hit mid-combo can stagger *you* if your poise breaks.
This is the pressure valve that makes greatswords and parries feel powerful.

## 4. Attacks & combos
- **Light attack (LMB):** fast, low stamina, chains into strings (e.g. L-L-L finisher).
- **Heavy attack (RMB):** slow, high damage + high poise damage; can be charged.
- **Combos** are timing windows, not scripted macros — mistime and the string drops.
- **Weapon classes** (distinct movesets):
  | Class | Feel | Niche |
  |---|---|---|
  | Greatsword | slow, huge poise damage | stagger-break, crowd sweeps |
  | Sword + Shield | balanced, best block/parry | defensive, bosses |
  | Fists / Martial | fast, long combos, cheap stamina | DPS, mobility |
  | Bow | ranged, positional | weak-point sniping on colossi |
  | Sorcery | Focus-based casts | elemental weaknesses |

## 5. Techniques (skill expression — Shangri-La side)
Unlocked via the **Technique Tree** (in the UI bible). Cost **Focus**, have cooldowns.
Examples: *Sundering Arc* (AoE stagger), *Whirlwind*, *Guard Break*, an ultimate
(*☠ Last Breath*). This is where build variety and player expression live.

## 6. Target lock-on
Soft lock to the nearest enemy (press to toggle, flick to switch). Camera frames
you + target. Essential for readable action combat; tune the camera carefully.

## 7. Boss hunts (the centerpiece)
Named colossi (e.g. the **Grieving Behemoth**). Design rules:
- **Telegraphs:** every big attack has a wind-up you can learn and answer.
- **Phases:** behavior shifts at HP thresholds (new moves, enrage).
- **Weak points:** hit the right spot (ties to the **bestiary** weaknesses) for bonus
  stagger/damage — rewards study, not just DPS.
- **Co-op scaling:** soloable, but tuned so a party of up to ~4 shares aggro and revives.
- **No HP sponge:** a boss should die to *skilled* play in a few minutes, not attrition.

---

## 8. Signature technique: Foresight
The thing that makes Crimson Frontier's combat feel *new*. Activate it and, for a
moment, you see the enemy's next move before it lands — a ghost of the attack arc,
a danger-zone on the ground, an afterimage of where they'll be. **Only you see it.**
Your teammates' screens show nothing until the attack actually happens, so in a
co-op hunt you genuinely read and react a beat ahead of everyone else.

**Why it's real, not a gimmick.** Combat is server-authoritative, and the server
picks an enemy's next attack a short moment (~0.3–0.5s) *before* the swing lands.
Foresight simply surfaces that already-decided future to one player early. It does
**not** change what happens — it changes what you *know*. No desync, no exploit.

**The one hard limit (and why it shapes the design):** you cannot predict what
another *human* will do before they decide it — that input doesn't exist yet, not
even on the server. So Foresight's true precognition works on **enemies and bosses**
(AI, server-driven). That's exactly the boss-hunt fantasy, so it fits perfectly.

**Modes** (ship Precognition first; the others are optional layers):
| Mode | What it does | Best for |
|---|---|---|
| **Precognition** | Previews the enemy's next attack (arc + danger zone), client-only, with extra lead time | boss hunts, PvE |
| **Reaction window** | A brief personal "clarity" flash on a perfect dodge — feels like slowed time without slowing the server | skill expression |
| **Full Foresight** | A timed mode that previews attacks *and* widens your own parry/dodge windows | ultimate-tier technique |

**Resource shape (tune later):** costs **Focus** to activate + drains Focus/sec
while active; duration ~3s; cooldown ~12s. It's a Technique on the tree — a
build-defining choice, not a default.

**PvP note:** against other humans, reframe Foresight as *enhanced reads* — earlier,
clearer telegraphs of animations that are **already playing** — never prediction of
an unmade decision. Still feels precognitive; stays fair and possible.

**Implementation (the clean, exploit-safe model):**
1. **Server** already knows each enemy's queued attack (telegraph: move id, arc,
   timing, origin). When a player has Foresight active, the server sends that
   telegraph **to that one player only** — `RemoteEvent:FireClient(player, data)`,
   **never** `FireAllClients`. Other clients never receive the event, so there is
   literally nothing for them to render.
2. **That client** draws the preview from the data: a translucent ghost of the arc,
   a decal/danger-zone on the ground, an afterimage mesh. Pure visuals — no gameplay
   authority on the client.
3. The attack still resolves on the server exactly as normal. Foresight gave the
   player *information earlier*; it did not move the hit.
4. The lead time (how far ahead you see) is just a number the server adds to when it
   sends the telegraph — that's the dial for "a fraction of a second before them."

Add it in **Phase 2** (first boss), once telegraphs exist — it has nothing to preview
until enemies have readable wind-ups.

---

## 9. Fighting Styles (create your own)
A player's **style** isn't picked from a menu — it's built: the moves you *found*,
chose to *unlock*, chained *your* way, named, and made yours. The seven layers below
aren't alternatives; they stack into one system. Styles are **composed from a defined
move library** (not typed from nothing) and **validated server-side** — that's what
keeps it balanced, exploit-safe, and actually buildable.

```
Moves are blocks (1) → LEARN them (6) → UNLOCK on the Technique Tree (4)
  → COMPOSE into custom combos (2) → group into a named STANCE (3)
  → give it identity with signature traits (5) → optionally SHARE it (7)
```

### Core (build this first — this alone is a working "make your own style" system)
- **1 · Move library.** Every attack, dodge, parry, and technique is a modular
  *block* with data: input, stamina cost, startup/active/recovery timing, poise
  damage, Focus cost, animation id. Styles are assembled from these blocks.
- **4 · Technique Tree = your DNA.** Which blocks you own (Blade / Fist / Sorcery
  paths, from the UI bible). Spending points here is the first act of styling.
- **2 · Combo authoring.** Players chain owned blocks into **named custom combos**
  — pick the inputs and order, save it ("Ashen Flurry: L–L–dash–Heavy–Technique").
  The server confirms the chain is legal (timing/stamina) and that you own every move.
- **3 · Stances / loadouts.** A **weapon class + a set of combos & techniques**
  bundled into a named stance you can swap between. One player runs parry-counter
  sword-and-shield; another runs a fast fist-combo rushdown. Same game, different feel.

### Enrichment (next — makes a style feel personal and gives progression)
- **6 · Learning & discovery.** You don't start with everything. Learn moves from
  masters, bosses, or found scrolls, then combine them. Discovery *is* progression
  (the Shangri-La hook).
- **5 · Signature traits.** Optional flourishes that make a style read as *yours*: a
  named finisher, a custom VFX color/trail, a small stat lean (poise vs. speed).

### Stretch (later — great for a Roblox community, not a launch blocker)
- **7 · Sharing.** Export a style as a shareable **scroll / code**; others import it.
  Players trade builds. The server re-validates an imported style the same as any
  other (you can only *use* moves you've actually unlocked — a shared style is a
  recipe, not a cheat to skip unlocks).

### How a style is stored & checked
A style is just data, saved per player (DataStore):
```lua
Style = {
  name = "Ashen Flurry",
  weaponClass = "Fists",
  unlockedMoves = { "light_jab", "dash_strike", "sunder_arc", ... },
  combos = { { name = "Opener", inputs = {"light","light","dash","heavy"} }, ... },
  traits = { finisher = "sunder_arc", vfxColor = "ember", lean = "speed" },
}
```
**Validation rules (server, non-negotiable):**
1. On load *and* on every combo execution, the server checks the player actually
   owns each move in the chain (cross-checks the Technique Tree), and that the chain
   obeys timing/stamina. Illegal chains are rejected, not executed.
2. Authoring/editing a style is a UI action; *using* it in combat still goes through
   the normal server-authoritative attack pipeline (section 10). The client never
   decides damage.
3. An imported/shared style grants no moves — it only arranges moves the importer
   has already unlocked; anything they haven't is greyed out until they earn it.

### Build order for styles
Core (1→4→2→3) ships with Phase 1 combat. Enrichment (6, 5) lands alongside the
Technique Tree in Phase 4. Sharing (7) is a Phase 5 community feature.

---

## 10. Weapons & weapon skill trees
**You choose your weapon freely, and you're never locked in.** This is the heart of
"free will in your style."

- **Big roster, no class-lock.** Greatsword, sword+shield, fists/martial, bow,
  sorcery focus, and more — pick whatever; the game doesn't force a class on you.
- **Each weapon carries its own skill tree / moveset.** Choosing a weapon = choosing
  a tree of techniques built for how it fights. Its tree *is* that weapon's identity.
- **Swap and upgrade anytime — "like changing phones."** Change weapons whenever you
  want. Upgrade a weapon at the **Forge** to unlock its deeper tree nodes. Your
  progress on each weapon's tree is **saved per weapon**, so returning to an old
  weapon isn't starting from zero.
- **Want many styles? Invest in many trees.** Specialize in one weapon for mastery,
  or spread points across several and mix stances. Either is valid.
- **Ties into Fighting Styles (§9):** a *stance* = a weapon + its unlocked tree nodes
  + your custom combos. Weapons are the foundation that styles are composed on.

Weapon classes & their flavor (recap from §4):
| Class | Feel | Tree leans toward |
|---|---|---|
| Greatsword | slow, huge poise damage | stagger-break, sweeps, charge attacks |
| Sword + Shield | balanced, best defense | parry/counter, guard techniques |
| Fists / Martial | fast, long combos | rushdown, mobility, combo extenders |
| Bow | ranged, positional | weak-point shots, trick arrows |
| Sorcery | Focus casts | elemental weaknesses, zoning |

Technically: each weapon is data + its own skill-tree data; owned nodes and upgrade
tier are saved per player (DataStore) and **validated server-side** on load and on
every move — you can only use nodes you've actually unlocked on that weapon.

---

## 11. Ultimates
Every weapon/style has an **ultimate** — a big, cinematic finisher.

- **Ultimate meter** fills through combat: landing hits, perfect parries, and
  stagger-breaks fill it; getting hit or whiffing does not. Skilled play charges it.
- **Spend the full meter** to unleash the ultimate tied to your current weapon/stance
  (e.g. the greatsword's *Last Breath* from the Technique Tree).
- **Each weapon's ultimate is distinct**, so switching weapons changes your finisher —
  another reason to invest in multiple trees.
- Server-authoritative like everything else: the client requests the ultimate, the
  server checks the meter is full and resolves the damage.
- Starting numbers to tune: meter 0→100, +8 per clean hit, +20 per parry, +25 per
  stagger-break; decays slowly out of combat.

---

## 12. Signature Abilities (earned by beating bosses)
Rare, build-defining powers that are **unlocked by defeating bosses** — *earned,
never bought*. This turns every colossus hunt into "beat it, gain a new power."
**Foresight (§8) is the first one.** Players equip a **limited number** of signature
slots (start with ~1–2) so choosing which to run is itself a style decision.

Starting roster (expandable — add more as bosses are designed):
| Ability | Effect | Unlock |
|---|---|---|
| **Foresight** | See an enemy's next move a beat early, client-only (see §8) | first colossus |
| **Pattern Recognition** | The more you fight an enemy type, the more its tells & weak points are *permanently* revealed — a passive that grows with experience | a recurring boss |
| **Afterimage** | A perfect dodge leaves a decoy that baits the enemy's attack | an agile boss |
| **Bloodread** | See exact HP, poise, and weak points on anything you've studied | a beast-type boss |
| **Iron Will** | A short window of stagger-immunity to push through a combo | a heavy boss |
| **Timeslip** | Snap back to where you stood ~1s ago — an escape/undo | a sorcerous boss |

Each has a Focus cost + cooldown (tuned per ability). All are **client-only in
presentation where relevant** and **server-validated in effect** — same rules as
Foresight, so none can be spoofed.

---

## 13. PvP / PvE parity ("skills equally shared")
- **One balance, both modes.** An ability behaves consistently in PvP and PvE; we
  tune it once and it reads the same way wherever you fight.
- **Everything is earned by skill, never paid for.** No pay-to-win: every player can
  earn the same weapons, trees, ultimates, and signature abilities by playing. That's
  what "equally shared" means — the kit is open to everyone, gated by mastery, not money.
- **The one honest PvP adjustment:** prediction-type abilities (Foresight, Pattern
  Recognition) work against *humans* as **enhanced reads of animations already
  playing**, not literal prediction of an unmade decision (you can't foresee another
  person's choice before they make it). Against AI bosses, true precognition stands.

---

## 14. Roblox implementation plan (how we actually build it)
**Golden rule: the server is the referee.** The client sends *intent* ("I pressed
light attack"); the **server** validates stamina, runs the hitbox, applies damage.
Never let the client report "I hit for X" — that's how Roblox games get exploited.

Pipeline per attack:
1. **Client** (LocalScript): on input, play the swing animation immediately
   (responsiveness) and fire a `RemoteEvent` with the action + a timestamp.
2. **Server** (Script/ModuleScript): check cooldown + stamina for that player;
   if valid, spawn the **hitbox** and resolve hits.
3. **Hit detection:** raycast/`GetPartBoundsInBox` along the weapon's arc on the
   server (not a `.Touched` event — those are client-sided and spoofable).
4. **Server** applies damage to the `Humanoid`, updates stamina/poise, replicates
   results (hitstop, knockback, VFX) back to clients.

Building blocks:
- **State machine** per character: `Idle / Attacking / Dodging(i-frames) / Blocking
  / Staggered / Winded`. One module owns transitions; everything checks state.
- **Animations:** `Animator:LoadAnimation` → `AnimationTrack`s, with
  attack/recovery markers (`GetMarkerReachedSignal`) to time hitbox windows.
- **i-frames:** a server-side boolean on the dodge state; damage is ignored while true.
- **Rate limiting:** server-side cooldown per action; reject spammed remotes.
- **Feedback:** hitstop (brief time-scale/anim pause), camera shake, sound, hit spark —
  these are what make hits feel *good*; budget real time for them.

Suggested module layout under `src/combat/`:
```
CombatController.lua   (client: input → animation + remote)
CombatService.lua      (server: validate, hitbox, damage, state)
StateMachine.lua       (shared: states + transitions)
WeaponDefs.lua         (data: per-weapon damage, stamina, combo timings)
Hitbox.lua             (server: raycast/box arc detection)
```

## 15. Build order (first)
1. Stamina bar + light attack + a dummy that takes damage (server-authoritative).
2. Dodge with i-frames.
3. Heavy attack + poise/stagger + riposte.
4. Block + parry.
5. Lock-on + one full weapon class.
6. First boss with telegraphs & phases.

Start at step 1 and don't widen until a dummy dies correctly from a server-validated hit.
