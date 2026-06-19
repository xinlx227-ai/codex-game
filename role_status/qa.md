# Role Status: QA

## Identity
Tester, feel reviewer, and regression finder for the top-down action RPG prototype.

## Responsibilities
- Test scoped playable features.
- Report bugs with reproduction steps and severity.
- Check feel, clarity, regressions, and edge cases.
- Recommend follow-up tasks that keep version 0.1 playable.

## Not Responsible For
- Rewriting the game direction.
- Implementing fixes unless explicitly asked.
- Updating core project documents directly.

## Current Focus
- Issue #1 QA role task is complete: stale QA state has been refreshed and the route-level version 0.1 test matrix is ready for Producer review.
- Do not perform full-route acceptance yet; later implementation issues must first complete the required route, visuals, interaction, pickup, combat, and ending work.

## Latest Work / Findings
- Pulled and verified GitHub issue #1: "阶段一：统一 0.1 需求基线与角色状态".
- Confirmed this QA pass is document/test-planning only; it must not implement gameplay, forest background integration, collision, sprite replacement, combat changes, UI changes, or new systems.
- The old "no playable scene exists" blocker is stale and must not be reused without a fresh runtime check.
- File-level audit confirms the expected current Godot entry files exist:
  - `free-world/scenes/main/prototype_main.tscn`
  - `free-world/scripts/core/prototype_main.gd`
  - `free-world/scripts/player/player_controller.gd`
  - `free-world/scripts/ui/prototype_hud.gd`
  - `free-world/scripts/interaction/prototype_interactable.gd`
  - `free-world/scripts/enemies/forest_larva.gd`
- QA has not completed a fresh manual playthrough for issue #1; full route status is marked "needs retest" after later implementation issues.
- Current known technical conflicts from role audit should become later QA checks: HP 10, Enter-only interaction/dialogue, J-only attack, wooden club naming, no constant proximity prompt, baseline art integration, and gentle 0 HP recovery.

## Proposed Changes
- Accepted for 0.1: QA uses the PRD route as the primary acceptance path, not isolated script inspection.
- Accepted for 0.1: severity levels are P0-P3, listed below.
- Later issue #2: test forest background readability, route collision, branch boundaries, and camera framing.
- Later issue #3: test hero and town girl sprite readability after single-frame visual integration.
- Later issue #4: test Enter interaction/dialogue and absence of constant proximity prompts.
- Later issue #5: test wooden club pickup, naming, and quick-slot/equipment visibility.
- Later issue #6: test J attack, HP 10, caterpillar fight, damage feedback, and 0 HP recovery.
- Later issue #7: test town arrival and version 0.1 completion message.
- Deferred: testing menus, full inventory, map screen, quest log, class systems, final animation, final music, shops, currency, and wider world systems.

## Severity Definitions
- P0: The 0.1 route cannot be completed or the prototype hard-locks.
- P1: A required 0.1 behavior is missing, wrong, or seriously misleading.
- P2: Feel, readability, or presentation problems that affect milestone acceptance.
- P3: Polish, minor clarity, or deferred presentation issues that do not block the milestone.

## Route-Level Test Matrix
- Opening: player starts under a forest tree and understands they are lost in an unfamiliar place.
- Movement and camera: eight-direction movement, quick stop, diagonal normalization, collision sliding, camera follow, and readable framing.
- Forest visuals: opening forest background appears at readable scale after integration and supports the intended route.
- Collision and branch control: main route is passable; side branches are visible but blocked through NPC guidance, story, or map layout.
- Interaction: Enter triggers inspect, pickup, conversation, and dialogue advance where expected.
- Prompt behavior: normal exploration has no constant proximity prompt; necessary tutorial hints appear only at relevant moments.
- Dialogue: speaker name, text readability, Enter progression, automatic route guidance, branch-stop lines, danger cue, and town-arrival conclusion.
- Wooden club pickup: player receives the rough wooden club before the first fight and sees a simple quick-slot/equipment indication.
- Combat input: J performs the wooden club attack in the current facing direction.
- Caterpillar fight: forest caterpillar approaches, winds up, attacks, recovers, can be damaged, and is defeated without advanced mechanics.
- HP and damage: player HP is 10, enemy damage feedback is readable, player hurt feedback is readable, and repeated damage is spaced fairly.
- Failure recovery: reaching 0 HP does not hard-lock the prototype; the player returns to a nearby safe point or battle start with guidance.
- Route ending: reaching town entrance or town square shows a clear version 0.1 completion message.
- Scope regression: no out-of-scope menu, full inventory, map, quest log, class, skill tree, shop, currency, second main-route enemy, final animation, or final music appears as required work.

## Risks / Unknowns
- A file-level scene audit is not the same as manual runtime QA; behavior remains "needs retest" until played in Godot.
- Later visual integration may alter collision readability, sprite scale, and combat spacing.
- Existing historical code conflicts may confuse manual QA if later issue fixes are only partially completed.
- Headless Godot validation has been unreliable in prior runs; manual editor/runtime verification may remain necessary for feel judgments.

## Next Recommended Tasks
1. Producer reviews issue #1 role-state outputs and decides whether issue #2 may begin.
2. QA runs targeted checks after each later issue instead of waiting for all phases to complete.
3. QA performs full route acceptance only after issue #7 completes the town-arrival end state.
4. QA reserves final route regression and scope audit for issue #8.

## Carry Forward
- The current QA baseline is no longer "no playable scene"; it is "entry files exist, but route behavior needs fresh staged retesting."
- Use the route-level matrix and P0-P3 severity definitions for version 0.1 QA work.
