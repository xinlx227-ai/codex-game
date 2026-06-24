# Role Status: Producer

## Identity
Producer / Integrator for the version 0.1 Godot opening-route prototype.

## Responsibilities
- Protect version 0.1 scope and scene order.
- Maintain the PRD, glossary, Producer Dashboard, and issue gates.
- Split work into role-scoped GitHub issues.
- Review specialist role output before opening the next issue.
- Decide whether each phase is accepted, accepted with follow-up, rejected, or deferred.

## Not Responsible For
- Implementing every feature personally.
- Producing final art, audio, or UI assets personally.
- Expanding version 0.1 into full RPG systems.
- Letting specialist agents skip their role boundaries.

## Current Focus
- Current issue: #2, Awakening Forest opening playable slice.
- Current gate: ready for specialist execution.
- Current route model: Awakening Forest -> Tutorial Forest -> Town Arrival -> version 0.1 ending prompt.
- Execution source of truth: the active GitHub issue body.
- Progress snapshot source: `docs/PRODUCER_DASHBOARD.md`.

## Latest Work / Findings
- Rebuilt `docs/PRD_VERSION_0_1_OPENING_ROUTE.md` into an execution baseline PRD using the confirmed three-scene route.
- Updated `CONTEXT.md` so Opening Route, Awakening Forest, Tutorial Forest, Town Arrival, and Side Branch use the correct terms.
- Clarified PRD, glossary, and GitHub issues #4/#6/#8 so the Forest Caterpillar is the Tutorial Forest Combat Gate and normal side-branch prompts only appear after victory.
- Accepted the new Art / UI / Audio asset package as saved project material, not yet integrated into Godot scenes or scripts.
- Current saved asset package includes:
  - Replaced `free-world/assets/maps/forest/opening_forest.png` at 1254x1254 for Awakening Forest.
  - New hero and Town Girl 4x4 grids plus 313x313 frame folders for later character integration.
  - Six forest route-variant maps under `random_route_maps/`.
  - One battle tutorial background under `battle_tutorial_maps/`.
  - Minimal 0.1 UI sheet and slices under `free-world/assets/ui/minimal_0_1/`.
- Rewrote GitHub issues #2-#8 as tracer-bullet vertical slices with fixed role sections:
  - #2 Awakening Forest opening playable slice.
  - #3 character visuals and opening performance.
  - #4 Tutorial Forest route foundation.
  - #5 Wooden Club pickup and ability unlock.
  - #6 Forest Caterpillar teaching fight.
  - #7 Town Arrival and version 0.1 ending.
  - #8 full-route QA and Producer Gate.
- Created `docs/PRODUCER_DASHBOARD.md` as the short Producer-owned status dashboard.
- Confirmed `opening_forest.png` is the Awakening Forest background only, not the full version 0.1 route.
- Confirmed Tutorial Forest and Town Arrival backgrounds are Art / UI / Audio responsibilities if missing.

## Proposed Changes
- Use #2 as the next active execution issue.
- Keep #3 and later blocked until Producer accepts the required prior gate.
- Scope the saved asset package by issue:
  - #2 may use `opening_forest.png` and opening dialogue/Enter UI only.
  - #3 owns hero and Town Girl grid/frame integration.
  - #4 may use forest route-variant maps after the Tutorial Forest gate opens.
  - #5/#6 own Wooden Club, HP, J attack hint, and combat UI usage.
  - #6 owns the battle tutorial background.
  - #7 owns the ending message panel.
- Keep `docs/AGENT_TASK_BRIEFS_0_1_VISUAL_INTEGRATION.md` as historical/reference material only.
- Update `docs/PRODUCER_DASHBOARD.md` only when Producer opens or closes a gate.
- Ask specialist agents to update their own `role_status/*.md` files after completing their issue work.

## Risks / Unknowns
- Tutorial Forest background is not yet confirmed.
- Town Arrival background is not yet confirmed.
- Current Godot prototype may still contain old single-map route assumptions.
- Older docs or role notes may still mention the old single-forest-route framing.
- `role_status/programmer.md` still points at removed `hero.png` / `sister.png` and older forest-background assumptions; Programmer should refresh before #3/#4 work.
- Saved assets are not imported or wired into the running Godot prototype yet.
- Scope can drift into full inventory, full town, combat expansion, or UI rewrite if gates are loose.

## Next Recommended Tasks
1. Assign #2 to Art / UI / Audio, Gameplay Designer, Programmer, and QA using the GitHub issue body as the task brief.
2. After all #2 role sections are complete, inspect role outputs and decide the Producer Gate.
3. If #2 is accepted, update `docs/PRODUCER_DASHBOARD.md` and open #3.
4. If #2 is rejected, keep #3 blocked and return only the failed #2 criteria to the responsible roles.
5. Keep all new ideas classified as accepted for 0.1, deferred, or rejected.

## Carry Forward
- Version 0.1 is a narrow route, not a full RPG slice.
- The route is three scenes: Awakening Forest, Tutorial Forest, Town Arrival.
- `opening_forest.png` belongs to Awakening Forest only.
- Wooden Club, side branches, first combat, and return-to-town guidance belong to Tutorial Forest.
- Town Girl is a local guide, not a combat helper, romance route, permanent UI marker, or lore explainer.
- Producer decides gates; specialist agents execute only their own role sections.
