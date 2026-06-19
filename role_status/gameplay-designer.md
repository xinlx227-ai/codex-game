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
- Issue #1: align the version 0.1 combat and input baseline before later implementation issues begin.
- Keep the first combat as one forgiving tutorial fight: wooden club versus forest caterpillar / larva-style monster.
- Do not expand combat into dodge, stamina, combos, classes, second enemies, or complex equipment.

## Latest Work / Findings
- Confirmed 0.1 baseline: the official first weapon term is wooden club, not wooden stick.
- Confirmed 0.1 baseline: the player has 10 HP.
- Confirmed 0.1 baseline: Enter advances interaction and dialogue.
- Confirmed 0.1 baseline: J is the attack key.
- Confirmed 0.1 baseline: the first enemy is a forest caterpillar / larva-style monster; slime remains a reserve weak enemy outside the main 0.1 route.
- The town girl warns and reacts but does not fight for the player.
- The first enemy pattern remains approach, wind-up, strike, recovery, and defeat.

## Proposed Changes
- Accepted for 0.1: one wooden club basic attack, directional from current facing, readable short range, modest cooldown.
- Accepted for 0.1: one forest caterpillar teaching encounter with visible anticipation before its attack.
- Accepted for 0.1: 10 HP, simple damage feedback, light knockback or hit flash, and gentle 0 HP recovery.
- Accepted for 0.1: no dodge, stamina, combo, class, skill tree, second main-route enemy, or complex equipment.
- Later issue #5/#6: tune wooden club attack range, active frames, cooldown, and whiff feedback after the asset and input baseline are integrated.
- Later issue #6: tune caterpillar HP, speed, wind-up, strike timing, recovery, contact rules, and player invulnerability spacing.
- Later issue #6: verify the 0 HP recovery location and guidance line so the player cannot become hard-locked.
- Rejected for 0.1: treating wooden stick as the official weapon name; it may appear only as stale historical wording to be replaced.

## Risks / Unknowns
- If enemy contact damage is always active outside the strike state, the first fight may feel unfair in a tight forest path.
- If the wooden club range is too short relative to sprite scale, new players may trade damage every swing.
- If the attack cooldown is too long, the wooden club may feel clumsy rather than vulnerable.
- If the caterpillar wind-up is too subtle without animation, QA may read damage as random.
- Final tuning depends on the later forest background scale, player sprite scale, collision shapes, enemy placement, and corridor width.

## Next Recommended Tasks
1. Producer reviews issue #1 role-state outputs and decides whether issue #2 may begin.
2. Programmer handles later issue #5 by renaming and wiring the weapon as wooden club with a minimal quick-slot/equipment state.
3. Programmer handles later issue #6 by setting HP to 10, narrowing attack input to J, and validating the caterpillar teaching fight.
4. QA tests whether a new player can win the first fight after seeing the caterpillar's wind-up, without using advanced mechanics.
5. Art/UI/Audio supplies or confirms minimal hit, hurt, pickup, HP, and wooden club slot readability when later issues ask for production-ready presentation.

## Carry Forward
- Version 0.1 battle design is intentionally minimal: readable first danger, wooden club confidence, forest caterpillar teaching fight, no advanced combat systems.
- Use the above tuning areas as ranges to verify in later issues, not as final locked numbers during issue #1.
