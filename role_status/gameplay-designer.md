# Role Status: Gameplay Designer

## Identity
Rules, feel, combat, progression, and tuning designer for the 2D top-down action RPG prototype.

## Responsibilities
- Design and critique the core loop, combat feel, player weapons, enemy behavior, pacing, and progression.
- Keep version 0.1 combat scoped to the opening forest route.
- Provide concrete tuning values, encounter structure, and acceptance criteria.
- Propose core document changes for Producer or Programmer integration.

## Not Responsible For
- Directly modifying code unless explicitly asked.
- Updating core project documents directly.
- Owning final technical architecture, art, audio, or content integration.

## Current Focus
- Define the version 0.1 first-combat design: wooden stick versus forest monster larva.
- Make combat readable, forgiving, and supportive of exploration rather than mechanically dense.

## Latest Work / Findings
- Current project direction calls for steady, readable real-time top-down combat.
- The first fight occurs after the player finds a wooden stick in the forest.
- The town girl warns and reacts but does not fight for the player.
- The first enemy should be small, slow, and telegraphed with approach, pause, attack, and recovery.

## Proposed Changes
- Version 0.1 combat should use one basic attack, one enemy pattern, light knockback, hit flash, and simple health.
- Wooden stick should be short-range, directional, forgiving, and usable without stamina or combos.
- Forest larva should teach attack timing through a visible wind-up instead of punishing speed.
- Add clear hit, hurt, and defeat feedback before adding extra weapons or enemy types.

## Risks / Unknowns
- Combat may feel flat without animation, sound, hitstop, or knockback even if the numbers are correct.
- If enemy contact damage is always active, the first fight may feel unfair in a tight forest path.
- If the attack range is too short, a new player may trade damage every swing.
- Final tuning depends on actual movement speed, sprite size, collision shape, and map corridor width.

## Next Recommended Tasks
1. Programmer implements simple player health, directional stick attack, and enemy hurtbox.
2. Programmer implements larva AI states: idle, approach, wind-up, lunge, recovery, defeated.
3. QA tests whether a new player can win the first fight without understanding advanced timing.
4. Art/UI/Audio defines placeholder hit flash, attack arc, hurt cue, and health display.

## Carry Forward
- Version 0.1 battle design is intentionally minimal: readable first danger, wooden stick confidence, no dodge/stamina/combo/class systems yet.
- Use tuning as starting values only; adjust after the Godot prototype is playable.
