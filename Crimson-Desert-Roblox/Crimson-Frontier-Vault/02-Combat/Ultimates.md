# Ultimates

Every weapon/style has an **ultimate** — a big, cinematic finisher.

- **Ultimate meter** fills through *skilled* play: clean hits, perfect parries, stagger-breaks.
  Getting hit or whiffing doesn't fill it.
- **Spend the full meter** to unleash the ultimate tied to your current weapon/stance
  (e.g. the Fists ultimate *Tempest Fist*).
- **Each weapon's ultimate is distinct**, so switching weapons changes your finisher —
  another reason to invest in multiple [[Weapons & Skill Trees|trees]].
- Server-authoritative (see [[Architecture]]): client requests, server checks the meter.

Starting numbers to tune: meter 0→100; +8 clean hit, +20 parry, +25 stagger-break; slow
decay out of combat.

Related: [[Combat System]] · [[Signature Abilities]].
