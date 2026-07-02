# Role Blackboard

## Rules
- Current collaboration only; not project truth or long-term role state.
- Statuses: `[todo]`, `[doing]`, `[done]`, `[rejected]`.
- Required item fields: `thread`, `source`, `owner`, `requester`, `priority`.
- Producer may edit any role's `@ Inbox`.
- Non-producer roles may edit only their own section and Producer's `@ Inbox`.
- Cross-role requests must go through Producer's `@ Inbox`.
- Work Notes are source material, not task queues.
- Keep each Recently Resolved section to the latest 10 items.

## Producer / Integrator

### @ Inbox
<!-- Items this role must handle or confirm. -->

### Work Notes
<!-- Short-term notes for current work only. Use date headings when useful. Do not preserve long chronological logs. -->

### Recently Resolved
<!-- Keep only the latest 10 items for this role. -->

## Art / UI / Audio

### @ Inbox
<!-- Items this role must handle or confirm. -->

### Work Notes
<!-- Short-term notes for current work only. Use date headings when useful. Do not preserve long chronological logs. -->

### Recently Resolved
<!-- Keep only the latest 10 items for this role. -->

## Gameplay Designer

### @ Inbox
<!-- Items this role must handle or confirm. -->

### Work Notes
<!-- Short-term notes for current work only. Use date headings when useful. Do not preserve long chronological logs. -->

#### 2026-06-24
- This module is for short-term gameplay-design coordination only: combat feel, tuning ranges, enemy behavior, pacing questions, acceptance criteria, and blocker requests that need Producer routing.
- Durable gameplay baseline remains in `role_status/gameplay-designer.md`, the PRD, and active GitHub issues.
- Do not use this section to assign work directly to Programmer, QA, or Art / UI / Audio; cross-role requests go through Producer's `@ Inbox`.

### Recently Resolved
<!-- Keep only the latest 10 items for this role. -->

## Programmer

### @ Inbox
<!-- Items this role must handle or confirm. -->

### Work Notes
<!-- Short-term notes for current work only. Use date headings when useful. Do not preserve long chronological logs. -->

#### 2026-06-24
- This module is for short-term Programmer coordination only: implementation tasks, technical blockers, verification notes, route integration risks, and requests that need Producer routing.
- Durable technical state remains in `role_status/programmer.md`, the PRD, active GitHub issues, and core project documents.
- Do not use this section to assign work directly to other non-Producer roles; cross-role requests go through Producer's `@ Inbox`.
- Discovered `@ Inbox` items are reported before work starts; they are not automatically executed unless the user or Producer asks.
- Issue #2 Programmer work implemented in `prototype_main.gd`: Awakening Forest background, locked opening self-talk, Town Girl entrance/dialogue/exit, movement unlock, and upper-path Tutorial Forest handoff placeholder. Needs GUI QA for timing, collision, and camera framing.

### Recently Resolved
<!-- Keep only the latest 10 items for this role. -->

## QA

### @ Inbox
<!-- Items this role must handle or confirm. -->

### Work Notes
<!-- Short-term notes for current work only. Use date headings when useful. Do not preserve long chronological logs. -->

#### 2026-06-24
- This module is for short-term QA coordination only: playtest scope, regression checks, findings, reproduction steps, severity calls, and blocker requests that need Producer routing.
- Durable QA state remains in `role_status/qa.md`, the PRD, active GitHub issues, and accepted Producer gates.
- Do not use this section to assign work directly to Programmer, Gameplay Designer, or Art / UI / Audio; cross-role requests go through Producer's `@ Inbox`.
- Discovered `@ Inbox` items are reported before work starts; they are not automatically executed unless the user or Producer asks.

#### 2026-06-25
- Issue #2 QA completed a static audit plus temporary headless flow harness for the Awakening Forest opening slice.
- Result: core flow passed. Player starts at the large-tree point, self-talk appears before control, movement stays locked through the opening sequence, Town Girl enters/talks/exits through the upper path, movement unlocks afterward, and the upper-path handoff placeholder triggers.
- Scope regression check: no Wooden Club is granted, attack input is disabled, HP/weapon UI is hidden in opening mode, no constant proximity prompt is visible, and Wooden Club / Forest Caterpillar appear only in placeholder handoff wording for later ownership.
- QA recommendation to Producer: accept Issue #2 with GUI follow-up for camera framing, collision feel, Town Girl movement timing, and perceived opening pacing.

### Recently Resolved
<!-- Keep only the latest 10 items for this role. -->
