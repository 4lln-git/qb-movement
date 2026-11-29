# HUD & Quick-Actions

The feel: the floating pop-up "System" panels of Solo Leveling / Shangri-La Frontier, but
**skinned to our world** — burnt-vellum and etched-iron plates with an ember glow, not
sci-fi glass. The point: **players act without stopping combat.**

## The one principle
**Nothing forces a pause.** Roblox is server-driven, so a panel is just an overlay — the
fight keeps going behind it. You can drink, swap, and read while still dodging.

## Three layers
1. **Quick-use hotbar** — tap to drink a potion mid-combo, no menu (the "potion answer").
2. **Radial quick-wheel** — hold → flick → use an item while the world keeps moving.
3. **System panels** — status / inventory / quests / unlocks as *non-blocking* overlays;
   option to auto-close the instant you take damage.

## Toasts
Sliding panels announce level-ups, loot, and unlocks — the "a box appears" moment, skinned:
> *◈ Signature Ability unlocked — Foresight.*

## Build
Client-side presentation over [[Architecture|server-authoritative]] combat — can't be
exploited. Quick-slots ship with Phase 1; full panels in Phase 3–4. Mobile: thumb-reachable
from day one.

Mockups: see [[Screens]]. Look: see [[Art Direction]].
