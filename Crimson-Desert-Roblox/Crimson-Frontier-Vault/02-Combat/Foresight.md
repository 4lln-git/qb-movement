# Foresight

The signature mechanic. Activate it and you see the enemy's next move *before* it lands —
a ghost of the attack arc, a danger-zone, an afterimage. **Only you see it**; teammates'
screens show nothing until the attack actually happens.

## Why it's real, not a gimmick
Combat is server-authoritative (see [[Architecture]]), and the server picks an enemy's next
attack ~0.3–0.5s *before* the swing. Foresight surfaces that already-decided future to one
player early. It changes what you *know*, not what happens — no desync, no exploit.

## The one hard limit
You can't predict what another *human* will do before they decide it. So true precognition
works on **enemies/bosses** (AI, server-driven) — perfect for the boss-hunt fantasy. In PvP
it's reframed as *enhanced reads* of animations already playing (see [[PvP vs PvE]]).

## Shape
Costs **Focus** + drains while active; ~3s duration, ~12s cooldown. It's **boss-unlocked** —
one of the [[Signature Abilities]].

## Implementation (exploit-safe)
Server sends the telegraph to **that one player only** (`FireClient`, never `FireAllClients`);
their client draws pure visuals; the hit still resolves server-side. The "fraction of a
second ahead" is just the lead time the server adds before sending.

Related: [[Combat System]] · [[Signature Abilities]].
