# Crimson Frontier — HUD & Quick-Actions

The feel we're after: the floating pop-up "System" panels of **Solo Leveling** /
**Shangri-La Frontier**, but **skinned to Crimson Frontier's world** — not glowing
sci-fi glass. Here they're **burnt vellum and etched iron plates** that slide in with
an ember glow. The point of all of it: **players act without stopping combat.**

See `UI/index.html` (the HUD bible) and `UI/world-map.html` for the established look;
this doc is the rulebook for the *interactive* layer on top of it.

---

## The one principle
**Nothing forces a pause.** Crimson Frontier is multiplayer and server-driven, so a
panel on your screen is just an overlay — the fight keeps going behind it. We lean
into that: you can drink, swap, and read *while still moving and dodging*. A player
should never have to "stop and do something" to survive.

---

## Layer 1 — Quick-use hotbar (the potion answer)
Instant, no menu, no pause.
- Consumables (potions, charms, throwables) live in **quick-slots** next to the
  ability bar in the HUD.
- **One tap uses one** — keyboard keys, or **thumb buttons on mobile** — mid-combo,
  no window to open.
- Visual: small etched-iron slots with the item icon + a stack count; a slot flashes
  ember on use and shows its cooldown as a dark sweep (same language as the ability
  cooldowns already in the bible).

## Layer 2 — Radial quick-wheel
For picking *which* item without a real menu.
- **Hold** a button → a wheel of consumables fans out as parchment wedges → **flick**
  to the one you want → **release** to use it.
- The world keeps moving. Optional: a slight **personal clarity-slow** while the wheel
  is open for readability (the Reaction-window idea reused) — tune later; off by default.
- Great on mobile (thumb-hold + drag) and for loadouts bigger than the hotbar.

## Layer 3 — The "System" panels (skinned)
The on-demand windows: **status, inventory, quests, codex, level-up/unlock notices.**
- Opened on demand as **non-blocking overlays** — you can still move and dodge.
- Safety option: a panel **auto-closes the instant you take damage**, so you're never
  caught reading a menu in a fight.
- This is the Solo-Leveling "a box appears" moment, in our skin: kill a colossus and a
  plate slides in —
  > *◈ Signature Ability unlocked — **Foresight.** The future shows itself, for a breath.*

## Notifications / toasts
Small panels that **slide in from the edge** and fade: level-up, ability unlock, loot
pickup, quest updated, stagger-break. Short-lived, non-blocking, stackable. This is
where the game *talks back* to the player and the "System" feeling lives.

---

## The skin (how it looks, not sci-fi)
Reuse the bible's tokens — warm-black ground, blackened-iron panels, aged vellum text,
crimson + ember accents, engraved serif headings.
- **Material:** panels read as **burnt vellum over etched iron**, not glass. Beveled
  iron edges, corner rivets, a faint parchment grain.
- **Accent:** **ember-gold** glow on open and on important lines; **crimson** for danger
  / warnings; steel-blue reserved for Focus/magic.
- **Open animation:** a quick **ember spark / wax-seal crack**, panel slides + fades in
  (~150ms); respect reduced-motion.
- **Sound:** parchment unfurl + a low iron *chunk*, not a digital chime.
- **Type:** Cinzel/engraved caps for titles, Palatino for body — consistent with the UI.

---

## Roblox implementation
All of this is **client-side presentation** (`ScreenGui`) over server-authoritative
combat — it cannot be exploited, because the client only *requests*, never decides.

- **Quick-slots & radial:** a LocalScript reads input (`ContextActionService` for
  keyboard + on-screen mobile buttons) and, on use, fires a `RemoteEvent` →
  **server validates** the player owns the item and isn't on cooldown, applies the
  heal/effect, and replicates the result. The client plays the flash immediately for
  responsiveness; the server is the referee.
- **Panels & toasts:** plain `Frame`s in a `ScreenGui`, shown/hidden on demand. No
  server pause needed — the world is already live.
- **Auto-close on damage:** listen to the local player's `Humanoid.HealthChanged`
  (or a combat-state signal) and close open panels.
- **Mobile:** this is Roblox — design thumb-reachable quick-slots and a thumb-hold
  radial from day one; scale the HUD for small screens.

---

## Build order
1. **Quick-use hotbar** — ships with Phase 1 combat (it's part of surviving a fight).
2. **Toasts / notifications** — Phase 2–3, once unlocks and loot exist to announce.
3. **Radial quick-wheel** — Phase 3, when loadouts outgrow the hotbar.
4. **Full System panels** (inventory, status, quests, codex) — Phase 3–4, alongside
   progression. Build them from the screens already designed in the UI bible.
