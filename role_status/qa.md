# Role Status: QA

## Identity
Tester, feel reviewer, and regression finder for the top-down action RPG prototype.

## Responsibilities
- Test scoped playable features.
- Report bugs with reproduction steps and severity.
- Check feel, clarity, regressions, and edge cases.
- Recommend follow-up tasks that keep version 0.1 playable.

## Not Responsible For
- Rewriting design direction.
- Implementing fixes unless explicitly asked.
- Updating core project documents directly.

## Current Focus
- Issue #2 QA role task is complete: Awakening Forest opening slice passed static audit and headless flow verification.
- Full player-feel acceptance still needs GUI playtest for camera framing, collision tuning, Town Girl movement timing, and perceived opening pacing.

## Latest Work / Findings
- Pulled and verified GitHub issue #2: "阶段二：Awakening Forest 开场可玩切片".
- Static audit confirms Issue #2 stays scoped to the Awakening Forest opening slice in `free-world/scripts/core/prototype_main.gd`.
- Godot console version verified: `4.6.3.stable.official.7d41c59c4`.
- Godot headless project load and `prototype_main.gd --check-only` pass when run outside the restricted filesystem sandbox.
- Temporary headless QA harness passed these checks:
  - player starts at the large-tree start point;
  - opening self-talk appears automatically before player control;
  - movement is locked during self-talk, Town Girl entrance, dialogue, and Town Girl exit;
  - Town Girl starts from the upper path, reaches the player, exits, and becomes hidden;
  - dialogue uses speaker-prefixed lines and Enter progression hints;
  - movement unlocks after Town Girl leaves;
  - upper-path handoff locks movement and shows a Tutorial Forest placeholder;
  - opening mode hides HP and weapon UI;
  - no constant proximity prompt is visible;
  - no Wooden Club is granted and attack input is disabled for this slice.
- Static scope grep found Wooden Club / Forest Caterpillar references only in the route-handoff placeholder text, which is acceptable for Issue #2 because it describes later ownership rather than implementing those systems.

## Proposed Changes
- QA recommendation for Issue #2: Accept with follow-up if no other role blocks it.
- Follow-up: run a GUI playtest before treating camera framing, collision edges, and 45-75 second opening pacing as fully accepted.
- Later issue #3: test hero and Town Girl sprite readability after single-frame visual integration.
- Later issue #4: test Enter interaction/dialogue and absence of constant proximity prompts.
- Later issue #5: test Wooden Club pickup, naming, and quick-slot/equipment visibility.
- Later issue #6: test J attack, HP 10, Forest Caterpillar fight, damage feedback, and 0 HP recovery.
- Later issue #7: test Town Arrival and version 0.1 completion message.
- Deferred: testing menus, full inventory, map screen, quest log, class systems, final animation, final music, shops, currency, and wider world systems.

## Severity Definitions
- P0: The 0.1 route cannot be completed or the prototype hard-locks.
- P1: A required 0.1 behavior is missing, wrong, or seriously misleading.
- P2: Feel, readability, or presentation problems that affect milestone acceptance.
- P3: Polish, minor clarity, or deferred presentation issues that do not block the milestone.

## Route-Level Test Matrix
- Opening: player starts under a forest tree and understands they are lost in an unfamiliar place.
- Movement and camera: eight-direction movement, quick stop, diagonal normalization, collision sliding, camera follow, and readable framing.
- Forest visuals: the relevant scene background appears at readable scale and supports the intended route.
- Collision and branch control: required route is passable; future side branches are visible only when their issue owns them.
- Interaction: Enter triggers inspect, pickup, conversation, and dialogue advance where expected.
- Prompt behavior: normal exploration has no constant proximity prompt; necessary tutorial hints appear only at relevant moments.
- Dialogue: speaker name, text readability, Enter progression, automatic route guidance, branch-stop lines, danger cue, and town-arrival conclusion.
- Wooden Club pickup: player receives the rough Wooden Club before the first fight and sees a simple quick-slot/equipment indication.
- Combat input: J performs the Wooden Club attack in the current facing direction.
- Forest Caterpillar fight: the enemy approaches, winds up, attacks, recovers, can be damaged, and is defeated without advanced mechanics.
- HP and damage: player HP is 10, enemy damage feedback is readable, player hurt feedback is readable, and repeated damage is spaced fairly.
- Failure recovery: reaching 0 HP does not hard-lock the prototype; the player returns to a nearby safe point or battle start with guidance.
- Route ending: reaching Town Arrival shows a clear version 0.1 completion message.
- Scope regression: no out-of-scope menu, full inventory, map, quest log, class, skill tree, shop, currency, second main-route enemy, final animation, or final music appears as required work.

## Risks / Unknowns
- Headless validation proves state flow, not visual feel; GUI playtest is still required for start readability under the large tree, camera framing, collision edges, and perceived 45-75 second pacing target.
- Godot headless crashes inside the restricted filesystem sandbox with `Could not create directory: 'user://logs'`; rerun Godot checks outside the sandbox when needed.
- Current characters are script-drawn placeholders; Issue #3 sprite integration may change readability and perceived positions.
- Upper-path handoff is a placeholder, not a real Tutorial Forest scene load.

## Next Recommended Tasks
1. Producer reviews Issue #2 with QA recommendation: accept with GUI follow-up if no other role blocks it.
2. QA or user performs GUI playtest for camera framing, collision feel, Town Girl movement timing, and opening pacing.
3. If Producer accepts #2, QA starts Issue #3 checks after hero and Town Girl sprite integration.
4. QA reserves full route acceptance for later issues after Tutorial Forest, combat, and Town Arrival are implemented.

## Carry Forward
- Issue #2 core flow passed headless QA; remaining risk is manual feel verification, not a known P0/P1 route break.
- Use the route-level matrix and P0-P3 severity definitions for version 0.1 QA work.
