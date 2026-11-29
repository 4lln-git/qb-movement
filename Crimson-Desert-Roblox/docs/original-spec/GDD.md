# CRIMSON FRONTIER — Master Game Design Document
*The working blueprint. Lore lives in CrimsonFrontier_LoreBible.docx; this is what you actually build.*

---

## 0. THE PITCH (memorize this)
An open-world PvP action-RPG on Roblox where the world was half-erased and redrawn in red
ink. You wake as a **Blank** (unfinished soul), get **Branded** with a permanent fighting
**Oath**, and fight/ally/betray/dive deeper for power — but every death **redraws you
thinner**. Skill > grind. No pay-to-win. The hook players literally ask for: **melee +
ranged + magic in one fluid, skill-based combat system.**

Three promises that make noise:
1. **Every death matters** (the Fade / permadeath tension — Deepwoken's addiction loop).
2. **Your Oath is forever** (identity + replay value + drama).
3. **No P2W, no battle pass** (the anti-slop selling point the market is begging for).

---

## 1. THE FASTEST DEV STACK (what pro Roblox devs actually use)

You want to code in a real IDE with Studio on the side. This is exactly how serious Roblox
teams work. Set this up ONCE and you'll build 3–5x faster than pasting scripts into Studio.

### 1.1 Core workflow — the "external editor" setup
| Tool | What it does | Why you need it |
|---|---|---|
| **VS Code** (or **Cursor**) | Your IDE. Cursor = VS Code + built-in AI. | Code lives on disk, in Git, with AI help. |
| **Rojo** | Syncs your files ↔ Roblox Studio live. | THE key tool. Edit in IDE, see it in Studio instantly. |
| **Rokit** | Toolchain manager (installs Rojo/Selene/StyLua at pinned versions). | One command sets up the whole team's tools. |
| **Wally** | Package manager (like npm for Roblox). | Pull in ProfileStore, Matter, etc. without copy-paste. |
| **Git + GitHub** | Version control. | Undo anything, branch, never lose work, collab. |

### 1.2 VS Code / Cursor extensions (install these)
- **Luau Language Server** (by JohnnyMorganz) — autocomplete, type-checking, go-to-definition for Roblox API.
- **Rojo** — the Rojo companion extension.
- **StyLua** — auto-formatter (like Prettier). Format-on-save.
- **Selene** — linter, catches bugs/bad patterns before you run.
- **Roblox API Explorer** / **Luau** syntax — nice-to-have.

### 1.3 Battle-tested libraries (pull via Wally — don't reinvent these)
- **ProfileStore** (successor to ProfileService) — **player data saving. NON-NEGOTIABLE for
  progression/levels.** Handles session-locking so data never corrupts or duplicates.
- **Replica / Replion** — server→client state replication (sync level, stamina, etc. safely).
- **Matter** (ECS) *or* keep it simple with plain ModuleScripts + a lightweight service
  pattern. For your first big game, **simple service modules beat a heavy framework.**
- **Signal** (GoodSignal) — fast custom events.
- **Promise** — clean async.
- **Zap** or **ByteNet** — typed, fast networking (better than raw RemoteEvents at scale).

### 1.4 Studio plugins (for art/animation/building — inside Studio)
- **Rojo plugin** — the Studio half of Rojo.
- **Moon Animator 2** — the standard for combat animations. Learn this; combat feel = animation.
- **Blender** (free, external) — custom weapons/props/characters. Export as .fbx/.obj.
- Building helpers: **Gapfill & Extrude**, **Resize Align**, **Archimedes**, **Tag Editor**
  (for CollectionService tags — you'll use these constantly for enemies/interactables).
- **Toolbox** (built-in) — free rigs, placeholder assets. Use for prototyping, replace later.

### 1.5 CI / advanced (later, optional)
- **Lune** — run Luau outside Roblox (for tests, build scripts, CI).
- **GitHub Actions** — auto-run tests + `rojo build` on every push.
- **TestEZ** or **Jest-Lua** — unit tests for your combat/XP math.
- **roblox-ts** — write in TypeScript if you prefer (optional; adds a build step).

### 1.6 One-time setup order
1. Install VS Code (or Cursor), Git, Node.js, and Roblox Studio.
2. Install **Rokit**, then `rokit add rojo-rbx/rojo`, `rokit add Kampfkarren/selene`, `rokit add JohnnyMorganz/stylua`.
3. `rojo init` in your project folder → creates `default.project.json` + `src/` structure.
4. Install the **Rojo Studio plugin**, click **Connect**.
5. `wally init`, add packages (ProfileStore, etc.), `wally install`.
6. Install VS Code extensions above. Commit to GitHub.
> After this: you edit `.luau` files in your IDE, save, and Studio updates live. Playtest in Studio.

---

## 2. THE WORLD — MAPS & REGIONS

Open world, seamless where possible (use **StreamingEnabled** so it scales). Four great
regions + endgame, on a difficulty gradient. (Full flavor in the Lore Bible, Book IV.)

### 2.1 THE HEARTHLANDS — *starter / safe-ish* (Levels 1–25)
Green, fully-real, name-keeping country. **Waking Field spawn.** Wardens enforce peace.
- **Firstlight** — main hub town. New players wake here. Vendors, trainers, quest board, the Branding shrine.
- **Wardensrest** — Ledger fortress. The Warden's Bell. Registration. Faction-start for the Ledger.
- **The Nameless Road** — the highway out; road-signs never keep their names.
- **The Wall of the Kept** — the memorial rampart (True-Faded players' names get inscribed here — huge retention/prestige feature).
- Sub-zones: Waking Field, Hearth farms, Smudge-woods (first mobs).

### 2.2 THE RUST REACH — *first open PvP* (Levels 26–75)
Red drylands, dead rivers, Author-towers leaking inkglass. **No Wardens. Duel-law.**
- **Emberhold** — the roaming Ember Clan moot-camp (mobile hub). Oath-mastery trainers, duel arena.
- **The Author-Towers (×17)** — dungeon towers with rearranging interiors + inkglass nodes (contested PvP resource).
- **Tower Seventeen** — sealed, silent since Year 861. Late-game mystery dungeon.
- **The Glass Caravan** — roaming neutral merchant (safe trade, letters between enemies).
- Sub-zones: iron pans, tower-shadows (redling spawns), bandit camps.

### 2.3 THE DROWNED VERSES — *descent / mystery* (Levels 76–140)
Sunken city-archipelago, black water, vertical combat, the Choir.
- **Port Vessel** — hub inside a beached impossible ship. Choir recruiters.
- **The Listening Stair** — Choir temple.
- **The Lower Drafts** — the DESCENT dungeon: stacked, earlier, wronger versions of the city. Each stratum deeper = harder + weirder.
- **The Undertow Gate** — gated deep passage (memory-toll to enter).
- Sub-zones: rooftop webs, flooded plazas, Drowned spawns.

### 2.4 THE UNWRITTEN — *endgame* (Levels 141–220)
Grey borderlands. No safe zones. Physics unreliable. The Unmade / Marginalia.
- **The Creep's Edge** — staked frontier where the grey advances; escort/defense content.
- **Marginalia outposts** — lucid-Unmade zones (endgame faction interaction).
- **The Margin** — world boss that erases the map behind it.
- Sub-zones: unwritten wastes, sketch-ruins, the pale light on the horizon.

### 2.5 THE DESK — *prestige endgame* (Levels 221–250)
The deepest Unwritten. The Reading Lamp, the Desk, the second pen. Raid-tier content +
the game's ultimate mystery. Where the True Fade can take even the careful.

---

## 3. FACTIONS & NAMED CHARACTERS

### 3.1 The Ledger *(Order — Hearthlands)*
Archive-government. "What is recorded, persists." Registers everything, uneasy about your Blank soul.
- **High Archivist Veymar** — current head of the Ledger (Year 900). Cold, careful, not evil.
- **Warden-Captain Holt** — commands Firstlight's Wardens. Tutorial protector.
- **Registrar Sella** — the clerk who can't classify you (early key NPC).
- **Quen-Vael** — keeper of the Restricted Folio (late-game mystery quests).

### 3.2 The Ember Clans *(Chaos-honor — Rust Reach)*
Nomad war-families. "The strong author themselves." Duel-law. Eleven great clans:
**Ash-Korr · Vurne · Kelldrake · Ondrath · Tal-Mor · Draeth-Kin · Merhold · Quenar ·
Sael-Vash · Durgan · Ashen-Tal.**
- **Chief Draeven** (Clan Ash-Korr) — dominant war-chief of the current circuit.
- **Brandmother Ashe** — keeper of Oath-lore; presides over the Branding.
- **Duel-master Rakh** — runs the Emberhold arena; PvP tutorializer.

### 3.3 The Choir of the Drowned *(Mystery-faith — Verses)*
Believes the Editor is a *reader*, not a destroyer, and the end is a *completion*. Fast-growing.
- **Sael-Ondra** — the First Hearer, founder (officially dead… but the Synod recites in her voice).
- **Hearer Ondrel** — your Choir contact at the Listening Stair.
- **The Undertow Synod** — nine deep-divers who speak in unison.
- **The Ferryman ("Quen")** — collects the memory-toll at the Undertow Gate.

### 3.4 The Unmade / The Marginalia *(Endgame antagonists/interlocutors — Unwritten)*
Souls the grey un-drew. The lucid ones ("the writing in the edges") are reasonable, patient, and closing in.
- **Saelvur the Twice-Closed** — the only soul to survive a True Fade; came back from the grey.
- **The Guest-greeter** — the Marginalia envoy who always calls a Blank player "the guest."

### 3.5 The Unbannered *(neutral/independent)*
The player's default home. The fire-truce (any campfire = neutral ground).
- **The Author's Hand** — immortal wandering NPC who fixes tiny errors; appears everywhere, described differently by everyone. Rare vendor / secret quest-giver.
- **The Margin's Keeper** — Ledger archivist writing against the grey out in the Unwritten (endgame questline).

---

## 4. COMBAT — THE CORE

### 4.1 Universal mechanics (everyone has these)
- **Stamina** — gates rolls, sprints, heavy/special attacks. Regens after a short delay.
- **Roll dodge + i-frames** (Q) — unlocks ~Level 2–3. Invincible ~0.4s, cooldown, costs stamina.
- **Light attack** (M1) — fast, low stamina. **Charged heavy** (hold M1) — camera shake + hitstop.
- **Parry** — unlocks ~Level 5. Timing-based; NOT the only defense (dodge/block/counter all valid).
- **Weapon weight** — dagger (fast/short) → greatsword (slow/shockwave). Weight changes movement + attack feel.
- **Weapon-agnostic** — your Oath modifies how ANY weapon behaves.
- **Healing = execution, not potions** — heal from perfect parries, kills, and low-HP executions.
- **Visual feedback over numbers** — stagger, color-shift, screen flash (damage numbers optional/toggle).

### 4.2 The Oaths (permanent combat styles — chosen at the Branding, ~Level 5)
Each is a **melee + ranged + magic hybrid** with a Gift and a Price. Buffs/debuffs make the
choice matter. (Exact numbers = separate "Oath Codex" doc — say the word.)

| Oath | Fantasy | Gift | Price | Signature |
|---|---|---|---|---|
| **Blade Phantom** | Refuse to be where the blow lands | Speed, dash afterimages, marks that detonate | Fragile; punished if pinned/grabbed | Afterimage dash; mark-detonate combo |
| **Earth Breaker** | The world moves for you | Hyper-armor, shockwaves, unshakable footing | Slow, can't dodge far, can't swim | Charged ground-slam AoE; hyper-armor stance |
| **Shadow Weaver** | Read one beat ahead | Wide parry windows, ranged shadow-work | A wrong read leaves you wide open | Perfect-parry counter; solid-shadow projectiles |
| **Soul Reaper** *(unlock: die once & refuse)* | Live at death's edge | Lifesteal on the edge, less lost per Fade | Permanently lower max HP | Execution lifesteal; power scales as your HP drops |
| **Verse Singer** *(unlock: deep Choir dive)* | Fight by reciting | Support/control, area effects | Channel-based, vulnerable while singing | Recited zone buffs/debuffs |
| **Emberbrand** *(Ember Clan signature)* | Aggression as fuel | Momentum-building fire pressure, ranged embers | Falls off if forced to turtle | Combo heat meter → burst |

> **Launch with 3–4 Oaths done GREAT** (Phantom, Breaker, Weaver + Soul Reaper as the secret).
> Add the others post-launch as content drops (free — builds hype, not paywalls).

### 4.3 Oath Mastery
Each Oath has **Mastery Ranks I–X**, unlocked by leveling + using the Oath. Mastery unlocks
new moves and *sidegrade* options (playstyle variety), NOT raw +damage. Keeps PvP skill-based.

---

## 5. PROGRESSION — LEVEL 1 → 250

**Design principle (honoring "no stat grind, skill > numbers"):** Levels mostly unlock
**access, mechanics, mastery, and cosmetics** — NOT vertical +damage stat inflation. There's
a **PvP power softcap** so a level 250 can't just delete a level 100 by stats; skill decides.
Think of it as **Renown** (account/character progression), not a damage ladder.

### 5.1 Tier map
| Levels | Tier | Region | What it's about |
|---|---|---|---|
| 1–25 | **The Waking** | Hearthlands | Learn combat; roll (L2–3), Branding/choose Oath (L5), parry (L5), first Mastery ranks. |
| 26–75 | **The Witness** | Rust Reach | Duel-law PvP, tower delving, Mastery III–V, weapon proficiencies, first faction rep. |
| 76–140 | **The Reading** | Drowned Verses | The descent, memory-tolls, Mastery VI–VIII, Soul Reaper/Verse Singer unlock paths. |
| 141–220 | **The Margin** | The Unwritten | Endgame PvE/PvP, Mastery IX–X, creep-defense, Marginalia contact. |
| 221–250 | **The Desk** | Deep Unwritten | Prestige raids, the ultimate mystery, top titles, True-Fade stakes at max. |

### 5.2 What you gain per level (the reward table)
- **Every level:** a small pool of **Attunement Points** (spend on horizontal sidegrades:
  stamina economy, roll distance, mastery utility — capped, not infinite +damage).
- **Milestone unlocks (mechanics/access):** roll (L2), Branding (L5), parry (L5), sprint-cancel
  (L10), second weapon slot (L15), Rust Reach access (L26), inkglass crafting (L40),
  Verses access (L76), deep-dive breathing (L100), Unwritten access (L141), Margin raids
  (L200), Desk access (L221).
- **Oath Mastery ranks** at set levels (new moves/sidegrades).
- **Cosmetic + prestige:** titles ("the Witnessed," "Tower-breaker," "Twice-Faded"),
  afterimage/aura color unlocks, weapon skins from milestones, name-in-brass eligibility.
- **Currency:** **Echoes** (soft currency, from play) + **Inkglass** (crafting) — never sold for real money.

### 5.3 The XP curve (concrete, tune later)
Formula for XP needed to go from level **L** to **L+1**:
```
XPreq(L) = round( 100 * L^1.5 )
```
Cumulative XP to REACH a level ≈ `40 * L^2.5`. Milestones:

| Level | XP for that level | ~Cumulative to reach | Feels like |
|---|---|---|---|
| 2 | 100 | 100 | seconds |
| 10 | ~3,160 | ~125k... (see note) | minutes each |
| 25 | ~12,500 | ~125,000 | end of tutorial region |
| 50 | ~35,400 | ~707,000 | comfortable mid |
| 75 | ~64,900 | ~1,950,000 | Verses-ready |
| 100 | ~100,000 | ~4,000,000 | veteran |
| 150 | ~183,700 | ~11,000,000 | endgame entry |
| 200 | ~282,800 | ~22,600,000 | Margin raids |
| 250 | ~392,800 | ~39,500,000 | max / prestige |

> Curve intent: **1–50 fast** (hook them), **50–150 steady**, **150–250 long-tail prestige**
> for the dedicated. Retune XP/hour after playtesting — start generous, tighten if needed.
> (The cumulative column is the `40*L^2.5` approximation; wire the exact per-level sum in code.)

### 5.4 HOW you gain XP (the XP system — no battle pass, ever)
XP comes from **playing the actual game**, weighted to reward skill + engagement:
- **Combat:** killing the miswritten (mobs), scaled by tier; big boss bonuses.
- **PvP:** duel-law wins (skill-weighted — beating someone higher-level = more XP; ganking low-levels = near-zero, anti-toxicity).
- **Delving:** clearing tower floors / Lower-Draft strata; **first-clear bonuses**.
- **Discovery:** finding named locations, lore, inkglass nodes (rewards exploration).
- **Contracts (the battle-pass replacement):** rotating **Noon Contracts** — free daily/weekly
  bounties from faction boards ("clear Tower Nine," "win 3 duels," "dive to stratum 3").
  Give big XP + Echoes + cosmetics. **Free for everyone. This is your engagement loop WITHOUT a paywall.**
- **Attendance (lore-flavored dailies):** tend a fire, hold a name, escort the Glass Caravan — light social XP.
- **Fade-tax:** dying loses a little banked XP progress (never a full level) — reinforces the death-stakes without being brutal.

---

## 6. MONETIZATION — MAKING MONEY WITHOUT A BATTLE PASS

You're right that a bad battle pass reads as slop. You still need revenue. The plan: **sell
identity and convenience, never power.** This is exactly what the anti-P2W crowd will pay for.

### 6.1 What you SELL (all cosmetic or fair-convenience)
- **Cosmetics:** weapon skins, armor/outfit sets, afterimage/aura colors, Oath VFX recolors,
  emotes, mount/glider skins, name-plate flair, title colors. **Rotating shop** (not a pass).
- **Cosmetic crates/gacha** *(optional, cosmetic-only, with duplicate protection)* — Roblox's biggest earner, but keep it 100% cosmetic and disclose odds.
- **Extra character (Blank) slots** — try other Oaths without deleting your main. (Fair; drives replay.)
- **Fade Insurance / extra loadout & bank slots** — convenience, not power (careful: never sell "don't lose progress" in a way that breaks the death-stakes; make it minor).
- **Private servers** — Roblox's built-in recurring revenue; friends-only worlds.
- **Founder's Pack** (early) — exclusive cosmetic set + title for early supporters. Builds a loyal core + early cash.
- **Supporter cosmetics tied to the lore** — e.g. buy a beloved's "name-locket" cosmetic.

### 6.2 What you NEVER sell
- No damage, stats, XP boosts that outpace f2p meaningfully, gear power, or Oath unlocks.
- No "pay to win duels." PvP prestige must be earned, or the whole selling point dies.

### 6.3 Why this still makes real money
- **Trading + cosmetic scarcity** create a player-driven economy (huge Roblox retention driver).
- **Rotating shop + limited cosmetics** create urgency without a coercive pass grind.
- **Identity sells:** in a game about a *permanent* Oath and a *kept name*, players pay to look like *their* legend.
- **Reputation compounds:** "the fair game" earns word-of-mouth → volume → cosmetics at scale beats P2W whales long-term.

---

## 7. DEVELOPMENT ROADMAP

Realistic for solo / tiny team. **MVP is playable in ~3 months; a "make-noise" launch ~7–9
months.** Ship the vertical slice, get players, iterate in public (weekly updates = trust).

| Phase | Duration | Deliverable |
|---|---|---|
| **0. Setup** | ~1 wk | Rojo + Rokit + Wally + Git + IDE stack. Empty project syncs to Studio. |
| **1. Combat Core** | 3–4 wk | Training dummy, stamina, roll+i-frames, light/charged attacks, hitstop, camera shake. Server-authoritative. FEELS GOOD. |
| **2. Oaths + Data** | ~4 wk | 3 Oaths done well + Branding flow. **ProfileStore data saving. Level/XP system.** |
| **3. Vertical Slice World** | ~6 wk | Hearthlands hub (Firstlight) + Rust Reach slice. StreamingEnabled. Basic quests/contracts. |
| **4. Enemies & Bosses** | ~4 wk | Mob AI (Smudges/Redlings), 1–2 real bosses with phases. XP rewards wired. |
| **5. PvP + Duel-law** | ~3 wk | Open-world PvP rules, duel challenges, arena, anti-gank XP weighting. |
| **6. Economy & Cosmetics** | ~3 wk | Echoes/Inkglass, cosmetic shop, Founder's Pack, private servers. Monetization live. |
| **7. Polish & Optimize** | ~4 wk | SFX, VFX, animation pass, performance (Actors for AI, streaming), UI polish. |
| **8. Closed Alpha → Launch** | ongoing | Invite testers, gather feedback (be transparent, patch weekly), then open launch + marketing push. |

**Marketing to make noise (run alongside Phase 5+):** dev-logs on YouTube/TikTok, combat GIFs
on X/Reddit, a Discord from day one, lean into the "no P2W, no battle pass, skill-based, every
death matters" angle — that's your differentiator and it's exactly what the complaint threads want.

---

## 8. BUILD-ORDER GOLDEN RULE
Combat feel FIRST. If the roll + one Oath + a dummy isn't fun, nothing downstream matters.
Then: data/progression → world → enemies → PvP → economy → polish. Everything server-authoritative.
Every new feature must trace back to the lore (Appendix A of the Lore Bible is the contract).

*Next docs available on request: the **Oath Codex** (exact combat numbers), a **Systems
Architecture spec** (client/server/data modules), or a **Region design doc** (per-zone NPCs,
nodes, quests).*
