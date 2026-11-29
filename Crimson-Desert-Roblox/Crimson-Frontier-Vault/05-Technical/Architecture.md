# Architecture

**Server-authoritative, always.** The client *asks*, the server *decides*, data *persists*.
Nothing the client says about damage, stamina, position-truth, or rewards is trusted.

## Folder layout (canon target — `src/`)
```
src/
  shared/      → ReplicatedStorage/Shared   (configs, enums, util, Formulas)
  server/      → ServerScriptService         (services: the referees)
  client/      → StarterPlayer/StarterPlayerScripts (controllers, HUD)
  net/         → RemoteEvents/Functions (typed, one place)
```
*(Phase 0 code currently lives in a flatter layout; migrating to this is a [[Reconciliation]]
to-do.)*

## Service pattern
Each system is a ModuleScript service with `Init(services)` then `Start()`. A bootstrap requires
them in order and injects dependencies. Examples: `CombatService`, `StatsService`,
`SkillTreeService`, `OathService`, `DataService`, `NoonContractService`.

## Combat flow (the exploit-safe loop)
1. Client fires intent on a **net** RemoteEvent (e.g. `LightAttack`).
2. Server validates **stamina / cooldown / i-frames** on that player's state.
3. Server runs the hitbox with **`workspace:GetPartBoundsInBox`** / raycast — **never `.Touched`**.
4. Server applies damage/poise, then replicates the outcome.
5. Client-only effects (Foresight preview, camera punch) go via **`FireClient(player)`** — never
   `FireAllClients` — so they can't be spoofed or seen by others. See [[Oaths]].

## Toolchain
Rojo (sync), Rokit (toolchain), Wally (packages), ProfileStore (data, [[Data & Saving]]),
Signal/Promise, StreamingEnabled, StyLua/Selene, TestEZ/Lune (CI).

## The Claude API link (server-only)
NPC dialogue / "the frontier reads you" uses the Anthropic API via a **Cloudflare Worker proxy**
(`backend/worker.js`) so the key never touches Roblox. `HttpService` is server-only; model
`claude-haiku-4-5` for real-time latency, handle `stop_reason:"refusal"`.

Related: [[Data & Saving]] · [[Phase 0 Slice]] · [[Source Documents|Architecture.md]].
