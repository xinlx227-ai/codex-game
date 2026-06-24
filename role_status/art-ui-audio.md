# Role Status: Art / UI / Audio

## Identity
Presentation, readability, feedback, and audiovisual direction owner for the 2D top-down pixel action RPG prototype.

## Responsibilities
- Define pixel-art style direction, scene readability, UI treatment, feedback cues, and lightweight audio needs.
- Keep asset work scoped to version 0.1 and the active GitHub issue.
- Distinguish usable assets, reference-only material, assets needing cleanup, and deferred polish.

## Not Responsible For
- Core gameplay rules, combat tuning, Godot implementation, collision authoring, or scene integration unless explicitly asked.
- Updating core Producer/PRD documents directly without current-turn approval.
- Full inventory, map, quest log, portraits, animation sets, final music, full UI rewrite, TileMap conversion, or map editor tooling.

## Current Focus
- Issue #2: Awakening Forest opening playable slice.
- Output visual/layout guidance only; Programmer owns implementation.
- Use `free-world/assets/maps/forest/opening_forest.png` as the Awakening Forest only, not the full 0.1 route.
- Use original image coordinates for guidance: 1254x1254 pixels, top-left `(0,0)`, bottom-right `(1254,1254)`.

## Latest Work / Findings
- Replaced `opening_forest.png` with the new blacksmith/crystal-style forest image; verified it is 1254x1254.
- Removed the old `hero.png` and `sister.png` source images from the active asset set.
- Added new transparent hero and Town Girl 4x4 character grids plus 313x313 frame folders under `free-world/assets/sprites/characters/`.
- Added six forest path-transition / route-variant maps under `free-world/assets/maps/forest/random_route_maps/`.
- Added one forest battle tutorial background under `free-world/assets/maps/forest/battle_tutorial_maps/`.
- Added minimal 0.1 UI asset sheet and six sliced UI pieces under `free-world/assets/ui/minimal_0_1/`.
- The map reads as a vertical center path with a large-tree clearing on the left-middle / lower-middle side.
- The new hero and Town Girl grids are better candidates for Issue #3 character visual integration than the removed source images.
- Existing placeholder scale expectation remains about 24x32 or 32x32 in-game; if imported sprites are used, keep foot anchors small and readable rather than displaying large source art.
- UI references remain style references only. They are not sliced production UI.

## Issue #2 Visual Guidance
- Coordinate status: all points below are approximate Art/UI/Audio guidance for Programmer, not final collision data.
- Recommended player start zone: `x 450-610, y 740-910`; preferred foot anchor around `(525,825)`.
- Town Girl upper-path entry zone: `x 550-780, y 0-100`; preferred foot anchor around `(660,55)`.
- Town Girl approach path: enter near `(660,55)`, walk down the center path near `x 610-720`, then angle left toward the tree clearing.
- Town Girl dialogue zone: `x 610-735, y 735-860`; preferred foot anchor around `(670,810)`, slightly northeast/east of the player.
- Town Girl exit: return along the same upper path to the entry zone and disappear near `y 0-90`.
- Player route exit: use the same upper-path exit zone, roughly `x 550-780, y 0-100`.
- Suggested walkable focus: tree-front clearing `x 400-720, y 680-920` plus upper path corridor `x 560-760, y 0-920`, excluding obvious props, trunks, roots, rocks, and dense foliage.

## Issue #2 Non-Walkable / Visual Blocker Guidance
- Big tree canopy and trunk should not be treated as walkable because the map is a flat image with no foreground layer: broadly avoid `x 185-720, y 255-690`, except the visible open ground at the tree front.
- Keep the trunk/root mass mostly blocked: around `x 390-605, y 560-820`, while preserving the chosen player start zone in front of the roots.
- Left forest edge and dense vegetation should function as boundary: roughly `x 0-150, y 0-1254`, with local adjustments for visible open grass.
- Top-left prop cluster, sign, tall grass, and cliff edge should block movement: roughly `x 330-520, y 45-270`.
- Left boulder/bush clusters should block movement: roughly `x 100-300, y 210-440`, plus lower-left rocks and bushes around `x 115-420, y 850-1130`.
- Right grave, berry bush, stones, and flower clusters should block movement: roughly `x 810-1070, y 190-570`.
- Right forest edge should be a boundary: roughly `x 1080-1254, y 0-1254`, with local adjustments for the path-side grass.
- Lower-right rune stone / grass cluster should block movement: roughly `x 760-1010, y 835-1120`.
- The south/lower path is visually present but not the Issue #2 route. If it remains visible, it needs a temporary route gate, camera clamp, or invisible boundary so players are directed upward.

## Scale / Layering Guidance
- Use bottom-center foot pivots for the hero and Town Girl.
- Keep characters on open ground or path edges; avoid placing them under the big canopy where the flat background would make them draw over tree leaves.
- Recommended on-map character height: about 32-48 pixels after crop/scale for Issue #2 readability.
- Character grid/frame integration belongs to Issue #3 unless the Producer explicitly moves that work earlier.
- If the new hero or Town Girl frames show transparency, crop, or scale artifacts after import, prefer the existing simple placeholders for Issue #2 rather than dirty imported sprites.
- Town Girl should be readable as the guide through movement direction and placement; do not add portraits or expression variants in this issue.

## Dialogue UI Requirement
- Use one simple bottom dialogue box for self-talk and Town Girl dialogue.
- Must show speaker identity for every line, including self-talk.
- Keep text to short lines with strong contrast; target at most 2-3 lines visible at once.
- Show a small Enter/confirm hint only while dialogue is active.
- Do not show HP, quick slot, J attack hints, inventory, map, quest log, portrait cut-ins, or constant proximity prompts in Issue #2.

## Proposed Changes
- Issue #2 can proceed with the above coordinate and readability guidance.
- Producer classification for the saved asset package:
  - Issue #2 may use `opening_forest.png`, `dialogue_box_with_name_plate.png`, and `enter_key_hint_badge.png` only if Programmer scopes UI integration into the opening slice.
  - Issue #3 owns hero and Town Girl grid/frame integration.
  - Issue #4 may use `random_route_maps/` only after Producer opens the Tutorial Forest route-foundation slice.
  - Issue #5/#6 own Wooden Club quick slot, HP display, J attack hint, and combat feedback UI.
  - Issue #6 owns the battle tutorial background.
  - Issue #7 owns the version 0.1 ending message panel.
- Tutorial Forest and Town Arrival background prompts/assets are not produced yet. When the user asks later, produce prompts aimed at obtaining usable assets in one step.
- Forest route-transition maps are saved as future route material, but are not part of the Issue #2 Awakening Forest opening scene unless the Producer explicitly assigns integration.
- Forest battle tutorial map is saved as future Wooden Club / Forest Caterpillar teaching-fight material, not as Issue #2 opening-scene work.
- Minimal 0.1 UI production material is now saved. Issue #2 should still only use the opening dialogue UI unless Producer/Programmer explicitly scopes additional UI integration.

## Risks / Unknowns
- The lower/south path may confuse players unless gated or framed away.
- The flat background has no separated foreground layer, so walking behind tree canopies will look wrong.
- New generated character frames may still need cropping, import scaling, and transparency validation before replacing placeholders.
- `role_status/programmer.md` still references removed `hero.png` / `sister.png`; treat that as stale until Programmer refreshes its role state.
- Coordinates need Programmer/QA verification after Godot import scale, camera settings, and collision setup.
- Tutorial Forest and Town Arrival prompts/assets are intentionally waiting for a later explicit prompt request.
- Minimal UI pieces still need Programmer import, slicing validation, text placement, scaling, and readability checks in Godot.
- Random route maps still need naming/usage decisions before implementation: crossroads, T-junction, Y-fork, curved side branch, stream bridge, and rune clearing loop.
- Battle tutorial map still needs later gameplay/programmer placement decisions: player entry, enemy spawn, safe reset, and return-to-town exit.

## Next Recommended Tasks
1. Programmer: implement Issue #2 using the visual coordinate guidance while treating it as approximate.
2. QA: verify start position, Town Girl upper-path entrance/exit, dialogue readability, movement unlock, upper exit, and absence of out-of-scope systems.
3. Programmer: when UI work is in scope, validate the saved minimal UI sheet and slices in Godot before replacing prototype HUD pieces.
4. Art/UI/Audio: when asked later, produce one-step asset prompts for Tutorial Forest and Town Arrival.
5. Programmer: refresh its role state before #3/#4 work so it stops pointing at removed character files and old 2048x2048 forest coordinates.

## Carry Forward
- `opening_forest.png` is Awakening Forest only.
- Issue #2 uses original 1254x1254 image pixel coordinates for visual guidance.
- Old `hero.png` and `sister.png` are no longer the active character asset names.
- New hero and Town Girl grids/frames are archived for Issue #3 character integration.
- Forest path-transition maps are stored in `free-world/assets/maps/forest/random_route_maps/` for later route conversion use.
- Forest battle tutorial background is stored in `free-world/assets/maps/forest/battle_tutorial_maps/` for later teaching-fight use.
- Minimal UI production assets are stored in `free-world/assets/ui/minimal_0_1/`.
- First weapon remains Wooden Club and first enemy remains Forest Caterpillar, but neither belongs in Issue #2.
- Keep version 0.1 practical: readable single-frame assets and minimal UI/feedback first, animation and final audio later.
