# CRIMSON FRONTIER — Systems Architecture Spec
*Phase 0 deliverable. This is the skeleton you build the whole game inside. Follow it and
you'll never wonder "where does this file go?"*

---

## 0. THE ONE IDEA
**The client asks. The server decides. The data persists.** Every system in this game is
one of those three roles. When you're unsure where code belongs, ask which role it plays.

- **Client** = read input, show things (UI, VFX, camera, animations). Trusts nothing, proves nothing.
- **Server** = the referee. All damage, stamina, i-frame validation, XP, loot, AI. The single source of truth.
- **Shared** = pure data + pure functions both sides need (Oath definitions, the XP formula, config).

If a LocalScript ever *decides* damage, XP, or an unlock, an exploiter can rewrite it. So it doesn't.

---

## 1. TOOLCHAIN FILES (project root)

Your repo root `CrimsonFrontier/` holds config files + a `src/` folder. Rojo maps `src/`
into Roblox. These four config files define the project:

### `rokit.toml` — pins your tools
```toml
[tools]
rojo = "rojo-rbx/rojo@7.4.4"
wally = "UpliftGames/wally@0.3.2"
stylua = "JohnnyMorganz/stylua@0.20.0"
selene = "Kampfkarren/selene@0.27.1"
```

### `wally.toml` — your dependencies
```toml
[package]
name = "you/crimson-frontier"
version = "0.1.0"
realm = "shared"
registry = "https://github.com/UpliftGames/wally-index"

[dependencies]
ProfileStore = "mad-studio/profile-store@1.0.0"   # data saving — CRITICAL
Signal       = "sleitnick/signal@1.5.0"           # fast events
Promise      = "evaera/promise@4.0.0"             # async
# Add later: Replica/Replion (replication), Zap (networking)
```
Run `wally install` → creates `Packages/`. Rojo maps it into `ReplicatedStorage`.

### `default.project.json` — the Rojo map (THE important one)
```json
{
  "name": "CrimsonFrontier",
  "tree": {
    "$className": "DataModel",

    "ReplicatedStorage": {
      "$className": "ReplicatedStorage",
      "Packages":  { "$path": "Packages" },
      "Shared":    { "$path": "src/shared" },
      "Net":       { "$path": "src/net" }
    },

    "ServerScriptService": {
      "$className": "ServerScriptService",
      "Server":    { "$path": "src/server" }
    },

    "StarterPlayer": {
      "$className": "StarterPlayer",
      "StarterPlayerScripts": {
        "$className": "StarterPlayerScripts",
        "Client":  { "$path": "src/client" }
      }
    },

    "Workspace":  { "$className": "Workspace", "$properties": { "StreamingEnabled": true } },
    "SoundService": { "$className": "SoundService" },
    "Lighting":   { "$className": "Lighting" }
  }
}
```

### `.gitignore`
```
/Packages
*.rbxl
*.rbxlx
*.lock
```

> Setup: `rokit install` → `wally install` → `rojo serve` → in Studio, Rojo plugin → **Connect**.
> Now edits in `src/` appear live in Studio.

---

## 2. THE FOLDER TREE

```
CrimsonFrontier/
├── rokit.toml  wally.toml  default.project.json  .gitignore
├── Packages/                      # wally installs here (git-ignored)
└── src/
    ├── shared/                    # → ReplicatedStorage.Shared  (pure data + pure funcs)
    │   ├── Config/
    │   │   ├── GameConfig.luau            # global tunables (stamina regen, roll cd, etc.)
    │   │   ├── ProgressionConfig.luau     # XP curve, level→unlock table (1–250)
    │   │   └── MonetizationConfig.luau    # cosmetic ids, product ids
    │   ├── Oaths/
    │   │   ├── OathTypes.luau             # the type definitions for an Oath
    │   │   ├── BladePhantom.luau          # one file per Oath = its data/stats
    │   │   ├── EarthBreaker.luau
    │   │   ├── ShadowWeaver.luau
    │   │   └── init.luau                  # registry: name -> Oath module
    │   ├── Weapons/
    │   │   ├── WeaponTypes.luau           # weight, base speed, range, moveset id
    │   │   └── WeaponRegistry.luau
    │   ├── Enemies/
    │   │   └── EnemyRegistry.luau         # Smudge, Redling, Drowned, boss stats
    │   ├── Util/
    │   │   ├── Formulas.luau              # XP math, damage math — pure, testable
    │   │   └── Types.luau                 # shared type aliases (PlayerData, etc.)
    │   └── Constants.luau                 # enums: OathName, DamageType, etc.
    │
    ├── net/                       # → ReplicatedStorage.Net  (RemoteEvent definitions)
    │   └── Remotes.luau                   # ONE place that creates/returns every remote
    │
    ├── server/                    # → ServerScriptService.Server  (the referee)
    │   ├── init.server.luau               # BOOTSTRAP: requires + starts all services
    │   ├── Services/
    │   │   ├── DataService.luau           # ProfileStore load/save/get
    │   │   ├── ProgressionService.luau    # grant XP, level up, apply unlocks
    │   │   ├── CombatService.luau         # resolve attacks, validate i-frames, deal damage
    │   │   ├── StaminaService.luau        # server-side stamina truth
    │   │   ├── OathService.luau           # Branding, mastery, apply Oath modifiers
    │   │   ├── EnemyService.luau          # spawn + own enemy AI (server)
    │   │   ├── PvPService.luau            # duel-law, anti-gank XP weighting
    │   │   ├── LootService.luau           # drops, Echoes, inkglass
    │   │   └── MonetizationService.luau   # process receipts, grant cosmetics
    │   └── Enemy/
    │       └── EnemyAI.luau               # AI behavior module (used by EnemyService)
    │
    └── client/                    # → StarterPlayerScripts.Client  (asks + shows)
        ├── init.client.luau               # BOOTSTRAP: requires + starts controllers
        ├── Controllers/
        │   ├── InputController.luau       # keybinds → fire intent to server
        │   ├── CombatController.luau      # play swing anims, request attacks
        │   ├── RollController.luau        # roll input + local VFX (server confirms i-frames)
        │   ├── CameraController.luau      # shake, lock-on, map view
        │   └── HudController.luau         # health/stamina bars, level, XP
        ├── UI/
        │   ├── BrandingScreen.luau        # the Oath-choice moment
        │   ├── HUD.luau
        │   └── ShopScreen.luau
        └── Effects/
            ├── Hitstop.luau               # local hitstop feel
            └── VfxPlayer.luau             # afterimages, impact fx
```

**Why this shape:** three top-level realms match the three roles. `shared/` is pure and
import-safe from anywhere. `server/` and `client/` never require each other — they only
talk through `net/Remotes.luau`.

---

## 3. THE SERVICE PATTERN (how a system is structured)

Every server system is a **Service** = a plain ModuleScript table with an `Init()` and a
`Start()`. No heavy framework needed. The bootstrap requires them in order.

```lua
-- src/server/Services/ProgressionService.luau
local ProgressionService = {}

local DataService          -- filled in Init (dependency)
local Formulas   = require(game.ReplicatedStorage.Shared.Util.Formulas)
local Remotes    = require(game.ReplicatedStorage.Net.Remotes)

function ProgressionService.Init(services)
    DataService = services.DataService   -- explicit dependency injection
end

function ProgressionService.GrantXP(player, amount)
    local data = DataService.Get(player)
    if not data then return end
    data.xp += amount
    while data.xp >= Formulas.XpForLevel(data.level) do
        data.xp -= Formulas.XpForLevel(data.level)
        data.level += 1
        ProgressionService._applyUnlocks(player, data.level)
        Remotes.LevelUp:FireClient(player, data.level)   -- tell client to celebrate
    end
end

function ProgressionService._applyUnlocks(player, level) --[[ unlock table lookup ]] end

function ProgressionService.Start() end   -- connect events here if needed

return ProgressionService
```

### The bootstrap wires them together (order matters)
```lua
-- src/server/init.server.luau
local Services = script.Services
local order = { "DataService", "StaminaService", "OathService",
                "ProgressionService", "CombatService", "PvPService",
                "EnemyService", "LootService", "MonetizationService" }

local loaded = {}
for _, name in order do loaded[name] = require(Services[name]) end
for _, name in order do loaded[name].Init(loaded) end     -- inject deps
for _, name in order do loaded[name].Start() end          -- go live
print("[Server] all services started")
```
The client mirrors this with **Controllers** (`init.client.luau`).

---

## 4. NETWORKING — the single remotes file

Every RemoteEvent is declared in ONE place so both sides agree. Start with raw Remotes;
swap in **Zap** (typed networking) later without touching callers much.

```lua
-- src/net/Remotes.luau
local RS = game:GetService("ReplicatedStorage")
local folder = RS:FindFirstChild("Remotes") or Instance.new("Folder", RS)
folder.Name = "Remotes"

local function ev(name)
    local e = folder:FindFirstChild(name) or Instance.new("RemoteEvent", folder)
    e.Name = name
    return e
end

return {
    -- client → server (intents; server validates)
    RequestAttack = ev("RequestAttack"),   -- {weapon, charge}
    RequestRoll   = ev("RequestRoll"),
    RequestBrand  = ev("RequestBrand"),     -- {oathName}  (permanent!)
    -- server → client (truth + feedback)
    LevelUp       = ev("LevelUp"),
    StaminaUpdate = ev("StaminaUpdate"),
    DamageDealt   = ev("DamageDealt"),      -- for hit VFX/numbers
    Branded       = ev("Branded"),
}
```

**Golden networking rules:**
1. Client sends *intent* ("I want to attack"), never *result* ("I dealt 30 dmg").
2. Server validates: enough stamina? off cooldown? in range? not stunned? THEN acts.
3. Server replicates the *outcome* back for the client to visualize.
4. Rate-limit every client→server remote (an exploiter will spam them).

---

## 5. DATA MODEL (what ProfileStore saves)

```lua
-- the shape of one player's saved profile (define in Shared/Util/Types.luau)
export type PlayerData = {
    -- identity
    oath: string?,          -- nil until Branded; then PERMANENT
    -- progression
    level: number,          -- 1..250
    xp: number,
    attunement: number,     -- unspent horizontal points
    masteries: { [string]: number },  -- oathName -> rank 0..10
    unlocks: { [string]: boolean },   -- "roll","parry","rustReach",...
    -- economy (soft only — never a "power" field that's for sale)
    echoes: number,
    inkglass: number,
    cosmetics: { [string]: boolean },
    equippedCosmetics: { [string]: string },
    -- meta
    tallies: number,        -- death count (the Fade scars)
    playtime: number,
}

local DEFAULT: PlayerData = {
    oath = nil, level = 1, xp = 0, attunement = 0,
    masteries = {}, unlocks = {}, echoes = 0, inkglass = 0,
    cosmetics = {}, equippedCosmetics = {}, tallies = 0, playtime = 0,
}
```
`DataService` wraps ProfileStore: `Load(player)` on join (session-locked), `Get(player)`
returns the live table, and it auto-saves + saves on leave. **Never write player data
anywhere except through DataService** — one owner prevents corruption/dupes.

---

## 6. TWO DATA-FLOW EXAMPLES (trace these end to end)

### A player rolls (dodge with i-frames)
```
1. Client: InputController sees Q → RollController fires Remotes.RequestRoll.
2. Server: CombatService checks StaminaService (cost ok?) + roll cooldown.
3. Server: if valid → deducts stamina, sets an i-frame flag on that player for 0.4s,
           applies the dash velocity, replicates StaminaUpdate.
4. Client: plays roll animation + afterimage VFX locally (feel is instant).
5. Later: when an enemy attack resolves on the SERVER, CombatService checks the
          i-frame flag → damage is ignored if the flag is active. (Client never decides this.)
```

### A player kills an enemy and levels up
```
1. Server CombatService applies the killing blow → enemy Humanoid dies on server.
2. EnemyService fires LootService (drop Echoes/inkglass) + ProgressionService.GrantXP.
3. ProgressionService adds XP, loops the level-up check against Formulas.XpForLevel,
   applies unlocks, saves via DataService.
4. Server fires Remotes.LevelUp → Client HudController shows the level-up flourish.
```

---

## 7. THE PURE FORMULAS FILE (testable, no Roblox needed)

```lua
-- src/shared/Util/Formulas.luau
local Formulas = {}

-- XP needed to go from level L to L+1  (from the GDD, Section 5.3)
function Formulas.XpForLevel(level: number): number
    return math.round(100 * level ^ 1.5)
end

-- damage after Oath + weapon + charge modifiers (kept simple/horizontal)
function Formulas.ComputeDamage(base: number, charge: number, oathMod: number): number
    return base * (1 + charge * 0.75) * oathMod
end

return Formulas
```
Because this file has zero Roblox dependencies, you can unit-test it with **Lune/TestEZ** in
CI — your progression math is verified before it ever runs in-game.

---

## 8. NAMING & STYLE CONVENTIONS
- **Files:** `PascalCase.luau` for modules; `init.server.luau` / `init.client.luau` for bootstraps.
- **Services** end in `Service`; **client Controllers** end in `Controller`.
- **Public** functions PascalCase (`GrantXP`), **private** prefixed `_` (`_applyUnlocks`).
- **Constants** in `SCREAMING_SNAKE` inside a config table.
- Run **StyLua** on save (formatting) and **Selene** before commit (linting). Zero excuses.
- One system = one file. If a file passes ~300 lines, it's probably two systems.

---

## 9. PHASE 0 CHECKLIST (do this to start)
1. Create the repo folder + the 4 config files (Section 1). `git init`.
2. `rokit install` → `wally install`.
3. Create the `src/` tree (Section 2) — empty `.luau` stubs are fine to start.
4. Write `net/Remotes.luau`, both bootstraps, and `DataService` first.
5. `rojo serve` → connect in Studio → press Play → confirm "[Server] all services started" prints.
6. Commit. **You now have a real, professional foundation** — every later feature slots in.

> Next: with this skeleton live, Phase 1 (Combat Core) means filling in CombatService +
> StaminaService + the client controllers. That's the "make it feel good" work — and now it
> has a correct place to live.
