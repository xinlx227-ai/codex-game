# Role Status: Art / UI / Audio

## Identity
Presentation, readability, feedback, and audiovisual direction owner for the 2D top-down pixel action RPG prototype.

## Responsibilities
- Define the current pixel-art style direction for characters, maps, props, enemies, UI, VFX, and audio.
- Keep asset requirements scoped to version 0.1: forest awakening, guided route, wooden club pickup, first caterpillar fight, and town arrival.
- Distinguish usable baseline assets, assets needing processing, reference-only images, and deferred polish.
- Specify UI states, combat feedback, pickup feedback, dialogue feedback, and lightweight sound cue needs.

## Not Responsible For
- Core gameplay rules, combat tuning, code implementation, or Godot scene integration unless explicitly asked.
- Updating core project documents directly without current-turn approval.
- Requesting menus, full inventory, map screen, quest log, portraits, full animation sets, final music, or other out-of-scope 0.1 polish.

## Current Focus
- Issue #1: align the 0.1 presentation baseline so later Agents use the same visual inputs and scope boundaries.
- Current style target: warm, cute, clear adventure pixel art with large readable shapes, soft dark outlines, forest greens, warm browns, and simple expressive characters.
- Use the existing generated assets under `free-world/assets/` as the 0.1 visual baseline; do not reopen protagonist direction or first-enemy selection for this issue.

## Latest Work / Findings
- Asset existence and visual pass completed for Issue #1.
- Direct 0.1 baseline inputs:
  - `free-world/assets/maps/forest/opening_forest.png`: exists, 2048x2048. Usable as the whole forest background for later integration; needs manual collision/trigger work by Programmer in later issues.
  - `free-world/assets/sprites/characters/player/hero.png`: exists, 1024x1024. Use as the single-frame hero baseline after crop/scale verification.
  - `free-world/assets/sprites/characters/npc/sister.png`: exists, 1024x1024. Use as the single-frame town girl baseline after crop/scale verification.
  - `free-world/assets/sprites/items/wooden_club.png`: exists, 2048x2048. Official first weapon baseline; treat as rough wooden club / abandoned forest object, not a fresh wooden stick.
  - `free-world/assets/sprites/enemies/forest_caterpillar.png`: exists, 2048x2048. Official first enemy baseline for the main 0.1 route.
- Reference-only inputs:
  - `free-world/assets/references/ui/hotbar_reference.png`
  - `free-world/assets/references/ui/health_ui_reference.png`
  - `free-world/assets/references/ui/dialogue_ui_reference.png`
- The UI reference images establish warm wood/gold panel language, heart/HP treatment, quick-slot framing, and dialogue-box tone; they should not be treated as ready sliced production UI.
- Visual inspection shows checkerboard backgrounds in the generated character, weapon, enemy, and UI reference images. Alpha sampling found no transparent pixels, so these images need transparency cleanup or masking before being treated as transparent sprites.
- Forest slime remains a reserve weak enemy asset only; it is not part of the 0.1 main-route first fight.

## Proposed Changes
- Accepted for 0.1: use opening forest, hero, town girl, wooden club, and forest caterpillar as the visual baseline.
- Accepted for 0.1: integrate character, NPC, weapon, and enemy as readable single-frame sprites before any animation work.
- Accepted for 0.1: UI needs are health display for 10 HP, wooden club quick slot/equipment slot, dialogue box, minimal Enter/J key hints, and version-end message.
- Later issue: crop/scale the hero, town girl, wooden club, and caterpillar for readable in-game size.
- Later issue: clean up transparency or mask checkerboard backgrounds before final sprite integration.
- Deferred: full walking animation, attack animation, portraits, expression variants, final music, full UI skin slicing, menu UI, map UI, quest log UI, and full inventory/equipment UI.

## Risks / Unknowns
- The generated sprite files use alpha-capable PNG formats but currently appear fully opaque in sampled pixels; direct use may show checkerboard backgrounds in-game.
- Current character and enemy images are single-frame and front-facing; they are acceptable for 0.1 readability but will not communicate movement direction or attack motion.
- The forest map is a full image, not a TileMap; art can support 0.1, but collision precision and path readability depend on later manual setup.
- UI references contain unrelated or malformed labels and watermark-like marks; use only their shapes, colors, and panel style as reference.
- Large source dimensions may cause inconsistent scale unless later integration sets clear crop, pivot, and nearest-neighbor import rules.

## Next Recommended Tasks
1. Programmer: in a later implementation issue, crop/scale baseline sprites and verify they appear without checkerboard artifacts.
2. Programmer: use the forest image as a whole background with manual collision and triggers; do not convert it to TileMap for 0.1.
3. Art/UI/Audio: define simple production-ready HUD pieces only when a later issue asks for actual asset creation.
4. QA: verify sprite readability, HP 10 UI readability, wooden club slot visibility, dialogue box readability, and whether hit/pickup cues are understandable without animation.
5. Producer: review Issue #1 role outputs before allowing #2 to start.

## Carry Forward
- Current 0.1 presentation baseline is: opening forest background, hero, town girl, rough wooden club, and forest caterpillar.
- The official first weapon term is wooden club. The official first enemy is forest caterpillar / larva-style monster.
- UI reference images are style references only.
- Keep version 0.1 practical: readable single-frame assets and minimal UI/feedback first, animation and final audio later.
