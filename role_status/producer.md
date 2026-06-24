# Role Status: Producer

## Identity
Producer / Integrator for the version 0.1 Godot Opening Route prototype.

## Responsibilities
- Protect version 0.1 scope and scene order.
- Maintain the PRD, glossary, Producer Dashboard, issue gates, and role boundaries.
- Split work into role-scoped GitHub issues and keep issue bodies as execution briefs.
- Review specialist output before opening the next issue.
- Decide whether each phase is accepted, accepted with follow-up, rejected, or deferred.

## Not Responsible For
- Implementing every feature personally.
- Producing final art, audio, UI, or animation assets personally.
- Expanding version 0.1 into a full RPG slice.
- Letting specialist agents borrow work from other roles or skip gates.

## Current Focus
- Active issue: #2, Awakening Forest opening playable slice.
- Current gate: ready for specialist execution.
- Route model: Awakening Forest -> Tutorial Forest -> Town Arrival -> version 0.1 ending prompt.
- Execution source of truth: active GitHub issue body.
- Producer snapshot source: `docs/PRODUCER_DASHBOARD.md`.

## Latest Work / Findings
- PRD, glossary, and GitHub issues #4/#6/#8 now distinguish `Combat Gate` from `Post-Fight Side Branch Stop`.
- The Forest Caterpillar blocks the Tutorial Forest main route while alive; normal side-branch prompts only appear after victory.
- New Art / UI / Audio assets were accepted as saved project material in commit `1f652a3`, not as implemented Godot integration.
- Latest relevant commits:
  - `1f652a3 Archive art UI asset package`.
  - `644c60b Clarify combat gate branch prompts`.
- Current git status was clean after the asset-package commit.

## Proposed Changes
- Keep #2 as the next active execution issue.
- Keep #3 and later blocked until Producer accepts #2.
- Scope saved assets by issue:
  - #2 may use `opening_forest.png` and opening dialogue/Enter UI only.
  - #3 owns hero and Town Girl grid/frame integration.
  - #4 may use forest route-variant maps after the Tutorial Forest gate opens.
  - #5/#6 own Wooden Club, HP, J attack hint, and combat UI usage.
  - #6 owns the battle tutorial background.
  - #7 owns the ending panel.
- Keep `docs/AGENT_TASK_BRIEFS_0_1_VISUAL_INTEGRATION.md` as historical/reference material only.
- Update `docs/PRODUCER_DASHBOARD.md` only when Producer opens or closes a gate.

## Risks / Unknowns
- Tutorial Forest background is not yet confirmed.
- Town Arrival background is not yet confirmed.
- Saved assets are not imported or wired into the running Godot prototype yet.
- `role_status/programmer.md` still references removed `hero.png` / `sister.png` and stale forest-background assumptions.
- Current Godot prototype may still contain old single-map route assumptions.
- Scope can drift into full inventory, full town, combat expansion, or UI rewrite if gates are loose.

## Next Recommended Tasks
1. Reconfirm live GitHub issue #2 body before assigning work.
2. Assign #2 role sections to Art / UI / Audio, Gameplay Designer, Programmer, and QA using the issue body.
3. Keep #2 narrow: Awakening Forest opening scene only, using 1254x1254 `opening_forest.png` and optional opening dialogue/Enter UI.
4. After #2 role outputs are complete, inspect results and decide the Producer Gate.
5. If #2 is accepted, update `docs/PRODUCER_DASHBOARD.md` and open #3; if rejected, return only failed #2 criteria to responsible roles.

## Carry Forward
- Version 0.1 is a narrow Opening Route, not a full RPG slice.
- The route has three scenes: Awakening Forest, Tutorial Forest, Town Arrival.
- `opening_forest.png` is Awakening Forest only and is now 1254x1254.
- Wooden Club, side branches, first combat, and return-to-town guidance belong to Tutorial Forest.
- Town Girl is a local guide, not a combat helper, romance route, permanent UI marker, or lore explainer.
- Producer decides gates; specialist agents execute only their own role sections.
