# Claude NPCs

AI-driven NPC dialogue and a dynamic game-master, powered by the **Claude API**.

## Why a proxy
Roblox can't call Claude directly: `HttpService` works only server-side, and the API key
must **never** ship inside a Roblox place. So:
```
Roblox server Script → Cloudflare Worker (holds the key) → Anthropic API
```
The Worker adds the secret key + a shared-secret gate, and can rate-limit.

## What it does (one endpoint, three modes)
- **npc** — in-character dialogue (e.g. Elder Ysolde of [[The Marches|Restwater]]).
- **gamemaster** — dynamic quests / events / narration.
- **lore** — bestiary / codex answering.

## Files
- `backend/worker.js` + `wrangler.toml` — the Cloudflare Worker proxy.
- `src/ClaudeService.lua` — server module calling the proxy (per-player cooldown).
- `src/NpcDialogueServer.lua` — a `RemoteFunction` so clients can chat to NPCs.

## Notes
- Needs "Allow HTTP Requests" in Studio (combat does **not**).
- For real-time chat, set the Worker's model to a fast one (e.g. Haiku) over the default.
- Before public launch: run displayed text through Roblox `TextService:FilterStringAsync`,
  and tighten rate limits.

Related: [[Architecture]] · [[Roadmap]].
