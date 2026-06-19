# Issue Workflow

## Decision

Version 0.1 execution is issue-first.

Each active GitHub issue body is the only execution task brief for that phase.
Specialist Agents complete only the role-scoped work assigned inside the active
issue. The Producer reviews the result and decides whether the project may move
to the next issue.

`docs/AGENT_TASK_BRIEFS_0_1_VISUAL_INTEGRATION.md` is reference material for
drafting or auditing issues, not an Agent startup checklist.

## Required Issue Structure

Every version 0.1 execution issue should use this structure:

```md
## Producer Gate
## Art / UI / Audio Tasks
## Gameplay Designer Tasks
## Programmer Tasks
## QA Tasks
## Acceptance Criteria
## Producer Decision
```

## Section Rules

- `Producer Gate`: states the phase goal, scope boundary, blocked inputs, and
  whether this issue may start.
- `Art / UI / Audio Tasks`: includes only visual, UI, feedback, and audio work.
- `Gameplay Designer Tasks`: includes only rules, feel, pacing, combat, and
  tuning decisions.
- `Programmer Tasks`: includes only implementation, technical integration, and
  technical verification work.
- `QA Tasks`: includes only test planning, playtest execution, findings,
  reproduction steps, and severity.
- `Acceptance Criteria`: defines what must be true before Producer review.
- `Producer Decision`: records accept, accept with follow-up, reject, or defer;
  only an accepted decision allows the next issue to start.

## Role Boundaries

Agents should not borrow work from another role unless the active issue
explicitly assigns that cross-role work. If a role finds missing information, it
should report the gap in its own output instead of expanding the issue scope.
