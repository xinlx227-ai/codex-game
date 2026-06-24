# Producer Dashboard

This dashboard is the Producer-owned status snapshot for version 0.1. It does
not replace GitHub issues, role status files, the PRD, or the glossary.

## Maintenance Rule

Only the Producer updates this file after accepting, rejecting, deferring, or
opening an issue gate.

Specialist agents update their own `role_status/*.md` files and the active
GitHub issue checklist. They do not use this dashboard as an execution brief.

## Current Issue

#2: Awakening Forest opening playable slice

## Current Gate

Ready for specialist execution.

## Issue Queue

- #1: Accepted with follow-up.
- #2: Ready. Awakening Forest opening flow.
- #3: Blocked by #2. Character visuals and opening performance.
- #4: Blocked by #2. Tutorial Forest route foundation.
- #5: Blocked by #4. Wooden Club pickup and ability unlock.
- #6: Blocked by #5. Forest Caterpillar teaching fight.
- #7: Blocked by #6. Town Arrival and version 0.1 ending.
- #8: Blocked by #7. Full-route QA and Producer Gate.

## Last Producer Decision

#1 passed with `Accept with follow-up`.

Issue #2 may start. Issue #2 must follow the rebuilt three-scene PRD and must
not treat `opening_forest.png` as the full version 0.1 route.

New Art / UI / Audio assets are saved but not integrated. For #2, only the
1254x1254 `opening_forest.png` Awakening Forest background and opening
dialogue/Enter UI slices may be used without opening a later gate.

Hero and Town Girl grids belong to #3. Forest route-variant maps belong to #4.
Wooden Club, HP, J attack, and combat UI belong to #5/#6. The battle tutorial
background belongs to #6. The version-end panel belongs to #7.

## Active Risks

- Tutorial Forest background is not yet confirmed.
- Town Arrival background is not yet confirmed.
- Existing prototype and older docs may still contain single-map route
  assumptions.
- Role status files can drift if specialist agents do not refresh them when
  starting their issue.
- Programmer role status still references removed `hero.png` / `sister.png`
  and stale forest-background assumptions.
- Saved art/UI assets can accidentally pull later issue scope into #2 unless
  Producer keeps the gate boundary strict.
- Scope can still expand into full RPG systems unless Producer gates remain
  strict.

## Next Producer Action

Assign #2 to specialist roles and review their output before opening #3.
