# Agent Task Briefs: Version 0.1 Visual Integration

## Status

Superseded as an execution checklist. The project now works issue-first:
each GitHub issue body is the only execution task brief for that phase.
Specialist Agents should complete only their role-scoped work inside the
active issue, then wait for Producer review before moving to the next issue.

This document remains useful as historical reference and source material for
drafting or auditing issue text, but it should not override the PRD,
`role_status/producer.md`, or the active issue body.

## Purpose

This document turns the Producer decision from question 26 into scoped work for specialist Agents.

The Producer remains the project brain: scope, priority, acceptance criteria, and review. Programmer, Art/UI/Audio, Gameplay Designer, and QA Agents execute within the boundaries below.

Primary source of truth:

- `docs/PRD_VERSION_0_1_OPENING_ROUTE.md`
- `role_status/producer.md`
- Existing Godot project under `free-world/`

If any older role-status file conflicts with the PRD or Producer status, follow the PRD and Producer status, then update that role's own `role_status/*.md`.

## Shared 0.1 Scope Lock

0.1 is a 5-10 minute opening route:

```text
wake under forest tree
-> meet local town girl
-> follow guided forest route
-> see but do not enter side branches
-> pick up rough wooden club
-> defeat first forest caterpillar
-> reach town arrival / town square
```

The highest product promise is exploration of an unfamiliar fantasy world. Combat, story, UI, and growth systems support exploration.

## Shared Must Not Build

- Full inventory.
- Equipment management.
- Skill tree.
- Job/class system.
- Dash, roll, stamina, parry, combo, or charged attack.
- Second enemy in the 0.1 main route.
- Full town exploration.
- TileMap conversion.
- Map editor workflow.
- Main menu, pause menu, settings, map screen, quest log, shop, or currency UI.
- Walking animation set, attack animation set, portraits, expression variants, final music, or final polished art.
- Capital, Demon King quest, original-world flashback, chosen hero reveal, or crossing-mechanism exposition.

## Brief 1: Programmer Agent

### Role

Implementation owner and technical integrator for the Godot prototype.

### Goal

Sync the current prototype with confirmed 0.1 rules and integrate existing baseline assets without adding new systems.

### Required Inputs

- PRD: `docs/PRD_VERSION_0_1_OPENING_ROUTE.md`
- Producer status: `role_status/producer.md`
- Current main scene: `free-world/scenes/main/prototype_main.tscn`
- Current core script: `free-world/scripts/core/prototype_main.gd`
- Player script: `free-world/scripts/player/player_controller.gd`
- HUD script: `free-world/scripts/ui/prototype_hud.gd`
- Interactable script: `free-world/scripts/interaction/prototype_interactable.gd`
- Enemy script: `free-world/scripts/enemies/forest_larva.gd`
- Baseline assets:
  - `free-world/assets/maps/forest/opening_forest.png`
  - `free-world/assets/sprites/characters/player/hero.png`
  - `free-world/assets/sprites/characters/npc/sister.png`
  - `free-world/assets/sprites/items/wooden_club.png`
  - `free-world/assets/sprites/enemies/forest_caterpillar.png`
  - `free-world/assets/references/ui/hotbar_reference.png`
  - `free-world/assets/references/ui/health_ui_reference.png`
  - `free-world/assets/references/ui/dialogue_ui_reference.png`

### Tasks

1. Update confirmed gameplay rules in the prototype:
   - Player max HP is 10.
   - Main interaction / dialogue advance key is Enter.
   - Remove constant proximity prompt behavior from normal exploration.
   - Attack key remains J.
   - First weapon naming is wooden club, not wooden stick.
   - First enemy remains caterpillar / larva behavior.

2. Integrate the forest map as a whole background image:
   - Use the existing forest PNG as the 0.1 route visual baseline.
   - Add manual collision and route blockers over the image.
   - Add manual trigger zones for branch stops, danger cue, and town arrival.
   - Do not convert the map into TileMap.

3. Integrate baseline sprites as single-frame objects:
   - Player uses the hero image.
   - Town girl uses the sister image.
   - Pickup uses the wooden club image.
   - Enemy uses the forest caterpillar image.
   - Scale and crop for readability; do not build full animation.

4. Keep the current lightweight systems:
   - Player movement.
   - Camera follow.
   - Interaction.
   - Pickup.
   - Dialogue triggers.
   - Branch stop triggers.
   - Caterpillar AI.
   - Health and damage.
   - Town arrival completion.

5. Update `role_status/programmer.md` after work:
   - Summarize files changed.
   - Note verification results.
   - List remaining technical risks.

### Acceptance Criteria

- The route can be played from forest awakening to town arrival.
- The forest image appears as the route background.
- Hero, town girl, wooden club, and caterpillar art appear at readable scale.
- Player HP displays and behaves as 10.
- Enter advances dialogue and triggers interaction.
- Normal exploration does not show constant proximity prompts.
- J attacks with the wooden club after pickup.
- Caterpillar can be defeated in roughly three hits.
- Route completion is shown after the caterpillar is defeated and the town arrival trigger is reached.
- No out-of-scope systems are introduced.

### Risks

- Generated PNGs may need transparency cleanup, cropping, or scaling.
- Full-image forest collision may feel imprecise until tuned by QA.
- Existing scripts are prototype-oriented; keep changes simple instead of starting a full architecture rewrite.

## Brief 2: Art / UI / Audio Agent

### Role

Presentation, readability, feedback, and audiovisual direction owner.

### Goal

Define and prepare the minimum visual/UI/audio requirements for 0.1 visual integration. Do not expand into final polish.

### Required Inputs

- PRD: `docs/PRD_VERSION_0_1_OPENING_ROUTE.md`
- Producer status: `role_status/producer.md`
- Current art/UI status: `role_status/art-ui-audio.md`
- Baseline visual assets under `free-world/assets/`
- Placeholder tracker: `docs/PLACEHOLDER_ASSETS.md`

### Tasks

1. Verify baseline asset usability:
   - Forest background.
   - Hero.
   - Town girl.
   - Wooden club.
   - Forest caterpillar.
   - UI reference images.

2. Produce an asset readiness note:
   - Which images can be used directly.
   - Which require cropping.
   - Which require transparency cleanup.
   - Which require scaling rules.
   - Which remain reference-only.

3. Define 0.1 UI requirements:
   - HP display for 10 HP.
   - Wooden club quick slot / equipment slot.
   - Dialogue box.
   - Minimal key hint style for Enter and J.
   - Version-end message style.

4. Define minimal feedback requirements:
   - Player hurt cue.
   - Enemy hurt cue.
   - Enemy defeat cue.
   - Wooden club swing cue.
   - Pickup cue.
   - Dialogue advance cue.

5. Optional, only if lightweight:
   - Recommend simple sound cue placeholders.
   - Recommend simple single-frame VFX cues.

6. Update `role_status/art-ui-audio.md` after work:
   - Keep it short and current.
   - Replace uncertainty already resolved by the Producer.

### Acceptance Criteria

- Programmer can tell exactly which visual assets to use for 0.1.
- UI gaps are explicit and prioritized.
- The brief does not request menus, inventory, maps, portraits, full animation, or final audio.
- Asset status distinguishes usable, needs processing, reference-only, and deferred.
- Role status no longer leaves first weapon or first enemy unresolved.

### Risks

- UI reference images may not be usable as direct sliced UI.
- The checkerboard backgrounds in generated images may not be true transparency.
- Character images may be too large or front-facing only; use single-frame integration first.

## Brief 3: Gameplay Designer Agent

### Role

Rules, feel, combat, pacing, and tuning designer.

### Goal

Validate and refine the 0.1 feel targets without expanding mechanics.

### Required Inputs

- PRD: `docs/PRD_VERSION_0_1_OPENING_ROUTE.md`
- Producer status: `role_status/producer.md`
- Gameplay status: `role_status/gameplay-designer.md`
- Current scripts if needed for values:
  - `free-world/scripts/player/player_controller.gd`
  - `free-world/scripts/enemies/forest_larva.gd`
  - `free-world/scripts/core/prototype_main.gd`

### Tasks

1. Refresh the combat design note around confirmed decisions:
   - Weapon is wooden club.
   - Player HP is 10.
   - First enemy is caterpillar / forest larva.
   - Attack key is J.
   - Interaction / dialogue key is Enter.

2. Define tuning targets:
   - Player movement speed feel.
   - Camera feel.
   - Wooden club attack range and cooldown.
   - Caterpillar HP, movement speed, wind-up, attack range, recovery, and damage.
   - Safe reset behavior if player reaches 0 HP.

3. Define route pacing targets:
   - Wake-up beat.
   - Town girl meeting.
   - First inspection.
   - Branch stop.
   - Danger cue.
   - Wooden club pickup.
   - First fight.
   - Town arrival.

4. Define acceptance criteria for first fight:
   - New player should almost always win after understanding J.
   - Fight should still create mild pressure.
   - Enemy attack should be learnable from the pause/wind-up.
   - Player should not need dodge, stamina, or advanced mechanics.

5. Update `role_status/gameplay-designer.md` after work.

### Acceptance Criteria

- Concrete tuning values or value ranges are provided.
- The design uses 10 HP and wooden club language.
- The first enemy remains a single caterpillar-style teaching fight.
- The proposal does not introduce new mechanics.
- QA can turn the acceptance criteria into a test matrix.

### Risks

- If art scale changes, attack range and collision feel may need re-tuning.
- Without animation or sound, combat can feel flatter than the numbers suggest.
- Tight forest collision can make a forgiving fight feel unfair.

## Brief 4: QA Agent

### Role

Tester, feel reviewer, and regression finder.

### Goal

Update stale QA state and prepare a full 0.1 route test matrix for the visual integration pass.

### Required Inputs

- PRD: `docs/PRD_VERSION_0_1_OPENING_ROUTE.md`
- Producer status: `role_status/producer.md`
- QA status: `role_status/qa.md`
- Godot project under `free-world/`
- Main scene: `free-world/scenes/main/prototype_main.tscn`

### Tasks

1. Refresh QA state:
   - Current QA status is stale and says no playable scene exists.
   - Confirm that a prototype scene and scripts now exist.
   - Update `role_status/qa.md` before or after test preparation.

2. Prepare the route-level test matrix:
   - Start and opening dialogue.
   - Movement and camera.
   - Forest background readability.
   - Collision and blocked paths.
   - Enter interaction.
   - No constant proximity prompt in normal exploration.
   - Dialogue progression.
   - Branch stop behavior.
   - Wooden club pickup and quick slot display.
   - J attack.
   - Caterpillar fight.
   - Player HP 10 and hurt feedback.
   - Failure recovery if HP reaches 0.
   - Town arrival and 0.1 completion.

3. Define severity categories:
   - P0: route cannot be completed.
   - P1: required 0.1 behavior broken or confusing.
   - P2: feel/readability issue that should be tuned before milestone acceptance.
   - P3: polish issue safe to defer.

4. After Programmer visual integration, run the route and report:
   - Findings.
   - Reproduction steps.
   - Severity.
   - Recommendation: accept, accept with follow-up, or reject milestone.

### Acceptance Criteria

- QA status no longer claims there is no playable scene.
- Test matrix covers the PRD's full external player-visible path.
- QA does not request out-of-scope systems as fixes.
- QA can clearly tell Producer whether the visual integration milestone passes.

### Risks

- Headless Godot may not be reliable on this machine; GUI playtest may be needed.
- If the Godot executable path is wrong or launches only through a nested console executable, document the exact path used.
- Visual scale and collision tuning may need multiple passes after asset integration.

## Producer Review Order

1. Art/UI/Audio confirms asset readiness and UI gaps.
2. Gameplay Designer confirms tuning targets.
3. Programmer integrates rules and assets.
4. QA tests the full route.
5. Producer accepts, defers, or rejects follow-up proposals.

## Producer Acceptance For This Round

This round is accepted when:

- The four role briefs are available to Agents.
- Each role has a clear next action.
- Out-of-scope boundaries are repeated in every brief.
- The next implementation milestone is clear: visual integration of the current playable prototype, not new systems.
