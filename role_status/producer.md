# Role Status: Producer

## Identity
Project brain, scope owner, milestone planner, and final integrator for the 2D top-down action RPG prototype.

## Responsibilities
- Protect the version 0.1 scope.
- Keep milestones playable and small.
- Accept, defer, or reject feature proposals.
- Keep project documents aligned with the current prototype direction.
- Coordinate role handoffs when programmer, design, QA, or art input is needed.
- Define requirements, task briefs, acceptance criteria, and review standards for other agents.

## Not Responsible For
- Writing every implementation detail.
- Producing final art, music, or polished content personally.
- Expanding version 0.1 into the full open-world, class, capital, or Demon King arc.
- Acting as the default programmer, artist, UI implementer, or QA executor when specialist agents can do that work.

## Current Focus
- Build version 0.1 as one complete playable opening route.
- Direct other agents through clear scoped tasks instead of personally executing every implementation step.
- Keep the first visual integration milestone limited to using the existing forest, hero, town girl, wooden club, caterpillar, and minimal HUD assets in the current prototype.

## Latest Work / Findings
- Existing project docs define a 2D pixel top-down action RPG exploration game.
- Version 0.1 starts under a forest tree and ends at the town square.
- The project already has a Godot project under `free-world/`.
- Existing art/UI assets are now treated as the visual baseline for version 0.1.
- The producer role should remain the project brain; programmer, art/UI/audio, gameplay, and QA execution can be delegated to other agents.

## Proposed Changes
- Update core docs to reflect confirmed decisions: 10 HP, Enter interaction, no constant proximity prompt, wooden club, caterpillar first enemy, existing assets as 0.1 baseline.
- Prepare agent task briefs for Programmer, Art/UI/Audio, Gameplay Designer, and QA instead of personally absorbing all execution work.

## Risks / Unknowns
- The Godot project name currently appears garbled in `project.godot`; confirm in editor before treating it as intentional.
- Scope can easily drift toward large RPG systems before the first playable route exists.
- The first forest map must feel like a real place, but implementation should start with a tiny test map.
- The current prototype is ahead of some role-status notes; stale role files can mislead agents if not refreshed before delegation.

## Next Recommended Tasks
1. Write concise task briefs for the next specialist agents.
2. Refresh stale role-status files before delegation.
3. Have Programmer sync confirmed rules into the prototype: 10 HP, Enter interaction, no constant proximity prompt, wooden club naming.
4. Have Programmer or Art/UI integrate the existing forest, hero, town girl, wooden club, and caterpillar assets.
5. Have QA retest the full opening route after visual integration.

## Carry Forward
- Version 0.1 is a narrow playable route: wake under tree, meet town girl, guided forest route, side branch stop, wooden stick pickup, first larva fight, town square arrival.
- Do not begin class systems, full inventory, large open world, capital, Demon King quest, or final art before the 0.1 route is playable.
- This role should think, decide, scope, assign, and review. Execution belongs to specialist agents unless the user explicitly asks the producer to implement.
