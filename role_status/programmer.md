# Role Status: Programmer

## Identity
Implementation owner and technical integrator for the Godot prototype.

## Responsibilities
- Implement scoped Godot gameplay features.
- Keep code simple, testable, and editor-friendly.
- Maintain technical notes and verification steps.
- Update technical task state when implementation changes the prototype.

## Not Responsible For
- Changing the core game direction without approval.
- Expanding version 0.1 into large RPG systems before the opening route is playable.
- Producing final art, audio, publishing, or monetization decisions.

## Current Focus
- Complete GitHub issue #1 programmer scope: audit the current technical baseline and refresh this role state.
- Do not implement issue #2 forest-background/collision work or later gameplay changes during issue #1.

## Latest Work / Findings
- Active issue: GitHub issue #1.
- Required Programmer input files exist:
  - `free-world/scenes/main/prototype_main.tscn`
  - `free-world/scripts/core/prototype_main.gd`
  - `free-world/scripts/player/player_controller.gd`
  - `free-world/scripts/ui/prototype_hud.gd`
  - `free-world/scripts/interaction/prototype_interactable.gd`
  - `free-world/scripts/enemies/forest_larva.gd`
- Current project main scene is `res://scenes/main/prototype_main.tscn`.
- Current prototype is ahead of the original empty-scene state, but behind the confirmed issue #1 baseline in terminology and rules.
- Confirmed conflicts with the issue #1 / PRD baseline:
  - Player max HP is still `5`, but the baseline is `10`.
  - Interaction and dialogue currently accept `E` and `Enter`; the baseline is `Enter`.
  - Attack currently accepts `Space` and `J`; the baseline is `J`.
  - First weapon code and text still use `wooden_stick`, `Wooden Stick`, and "stick"; the baseline term is wooden club.
  - Normal exploration still shows proximity prompts through `show_prompt`, but the baseline says no constant proximity prompts.
  - The prototype still uses script-drawn placeholders instead of the baseline forest, hero, sister, wooden club, and caterpillar images.
- Non-conflicting current baseline:
  - The first enemy script is a larva/caterpillar-style enemy with idle, chase, wind-up, recovery, and defeat states.
  - The enemy has 3 HP and 1 damage, matching the intended teaching-fight direction.
  - The current route includes branch-stop triggers and a town-arrival completion trigger.

## Proposed Changes
- Issue #2 should integrate `free-world/assets/maps/forest/opening_forest.png` as the whole-route background and place manual collision/blockers over it.
- Issue #3 should replace script-drawn player and town girl visuals with `hero.png` and `sister.png`.
- Issue #4 should narrow interaction/dialogue to `Enter`, remove constant proximity prompts, and keep only minimal contextual teaching.
- Issue #5 should rename and wire the weapon as wooden club, use `wooden_club.png`, and show a minimal equipped/quick-slot state.
- Issue #6 should set player HP to 10, narrow attack input to `J`, and verify the caterpillar teaching fight and 0 HP recovery.
- Issue #7 should keep the existing town-arrival completion gate but update the ending copy to the final PRD tone.

## Risks / Unknowns
- Issue #1 intentionally does not fix the code conflicts; they must not be treated as completed until their later issues run.
- Current code reads keys directly instead of using Godot InputMap actions, which is acceptable for the prototype but may complicate later rebinding or QA notation.
- Script-drawn map geometry and manual coordinates may not line up with the forest background once issue #2 starts.
- Existing prompt and weapon naming text can mislead QA if issue #4/#5 have not completed yet.

## Next Recommended Tasks
1. Producer reviews issue #1 role-state outputs and decides whether #2 may begin.
2. Programmer starts issue #2 only after Producer accepts or explicitly allows the next phase.
3. Keep future fixes scoped to the active issue body, not the historical visual-integration brief.

## Carry Forward
- Version 0.1 remains narrow: wake under tree, meet town girl, guided forest route, side branch stop, wooden club pickup, first caterpillar/larva fight, town arrival.
- The active GitHub issue body is the execution task brief; historical docs are reference only.
- Issue #1 programmer work is an audit and role-state refresh, not gameplay implementation.
