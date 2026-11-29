# First build prompt — paste this into a fresh Claude Code (or Claude) session

I'm building a skill-based action RPG in Roblox Studio called "Crimson Frontier"
(inspired by Crimson Desert + Shangri-La Frontier). Full spec is in the attached brief —
read it, but do NOT build the whole game. We build ONE thing at a time and test each
before moving on.

## This session's ONLY goal: the fighting core
Make combat FEEL good against a training dummy before any world/map/boss exists.
Build exactly these, in order, and stop after each so I can test in Studio:

1. **Setup** — create the folder structure from the brief (Workspace/Enemies,
   MapRegions, SpawnPoints; ServerScriptService/GameSystems;
   ReplicatedStorage/{RemoteEvents, EnemyTemplates}). Add a SpawnLocation.

2. **Training dummy** — a static R15 rig in Workspace/Enemies with a Humanoid, 200 HP,
   that takes damage and shows a health bar above its head. It does NOT attack yet.

3. **Roll dodge with i-frames** — press Q to roll in the movement direction. Invincible
   during the ~0.4s roll window, then a short cooldown with an on-screen cooldown bar.
   Costs stamina.

4. **Light + charged heavy attack** — left click = light attack; hold = charged heavy
   (camera shake + brief hitstop on hit). Both cost stamina and damage the dummy.

5. **Stamina system** — bar on screen, drains on roll/attack, regens after a short delay.

6. **ONE combat style ("Blade Phantom")** — applied as a modifier so it works with any
   weapon. Test it with a sword AND a dagger to prove it's weapon-agnostic.

## Hard requirements
- **Server-authoritative**: all damage, stamina validation, and i-frame checks run in
  server Scripts (ServerScriptService) via RemoteEvents. LocalScripts only read input and
  drive UI. Do NOT put damage logic in a LocalScript — it must not be client-exploitable.
- Use ModuleScripts for shared logic (stamina, styles) so I'm not copy-pasting.
- Comment the code so I can learn — explain what each system does and why.
- After each of the 6 steps, tell me exactly what to click/press to test it, then WAIT
  for me to confirm before continuing.

Start with step 1.
