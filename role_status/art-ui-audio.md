# Role Status: Art / UI / Audio

## Identity
Presentation, readability, feedback, and audiovisual direction owner for the 2D top-down pixel action RPG prototype.

## Responsibilities
- Define the current pixel-art style direction for characters, maps, props, enemies, UI, VFX, and audio.
- Keep asset requirements scoped to version 0.1: forest opening, guided route, pickup, first combat, and town-square arrival.
- Maintain a clear distinction between final/usable assets, reference assets, and future placeholders.
- Specify UI states, combat feedback, hit feedback, pickup feedback, and sound cue needs.
- Provide prompts or asset requirements when new visual/audio material is needed.

## Not Responsible For
- Core gameplay rules, combat tuning, code implementation, or Godot scene integration unless explicitly asked.
- Updating core project documents directly without current-turn approval.
- Expanding art scope into the capital, job/class routes, large open world, final music, or polished full animation sets before version 0.1 is playable.

## Current Focus
- Support the playable 0.1 forest tutorial route with enough readable art and UI to build the first implementation pass.
- Current style target: warm, cute, clear adventure pixel art with large readable shapes, soft dark outlines, forest greens, warm browns, and simple expressive characters.
- Use existing generated assets as the current visual baseline rather than the earlier PixelLab protagonist experiments.

## Latest Work / Findings
- Usable character assets are in place:
  - `free-world/assets/sprites/characters/player/hero.png`
  - `free-world/assets/sprites/characters/npc/sister.png`
- Usable map asset is in place:
  - `free-world/assets/maps/forest/opening_forest.png`
- Teaching combat assets are in place:
  - `free-world/assets/sprites/items/wooden_club.png`
  - `free-world/assets/sprites/enemies/forest_caterpillar.png`
  - `free-world/assets/sprites/enemies/forest_slime.png`
- UI reference images are in place:
  - `free-world/assets/references/ui/hotbar_reference.png`
  - `free-world/assets/references/ui/health_ui_reference.png`
  - `free-world/assets/references/ui/dialogue_ui_reference.png`
- The user now wants the teaching weapon treated as a wooden club / abandoned wild object rather than a fresh stick.
- The caterpillar monster and forest slime are both valid tutorial-scene weak enemy assets; caterpillar can serve the first scripted fight, slime can be a secondary weak enemy or reserve.

## Proposed Changes
- Producer or Programmer should update core docs from "wooden stick" to "wooden club" if this change is accepted as canonical.
- Producer or Programmer should clarify whether the first enemy remains the caterpillar monster or changes to forest slime; current art supports either, but the existing docs still name a larva/caterpillar-style first enemy.
- Add a project asset tracking document such as `docs/PLACEHOLDER_ASSETS.md` or `docs/ASSET_LIST.md` so final, reference, placeholder, and pending assets do not blur together.
- When implementing Godot scenes, import large generated images with nearest-neighbor filtering and pixel-preserving settings.

## Risks / Unknowns
- Several generated PNGs visually show checkerboard backgrounds; verify alpha transparency before treating them as final transparent sprites.
- Current character and enemy images are single-frame assets; movement, attack, hit, and death animations are not yet available.
- The forest map is a full image, not a tilemap; collision and path blocking will need manual shapes or later tile conversion.
- UI images are references only, not extracted production UI elements yet.
- Some asset dimensions may be larger than the planned 24x32 / 32x32 sprite scale and may need consistent scaling/cropping.

## Next Recommended Tasks
1. Create actual UI assets: dialogue box, interaction prompt, and health UI.
2. Create or choose a simple town entrance / town square map for the end of version 0.1.
3. Verify transparency and crop/scale the hero, sister, wooden club, caterpillar, and slime for Godot use.
4. Define minimal animation needs: player idle/move, sister idle, enemy idle, enemy hit, wooden-club attack cue.
5. Add basic sound cue requirements: forest ambience, footstep, pickup, dialogue blip, swing, hit, enemy defeat.

## Carry Forward
- Current final visual baseline is the Gemini-generated hero, sister, opening forest map, wooden club, caterpillar, and forest slime stored under `free-world/assets/`.
- Earlier PixelLab protagonist candidates are not the protagonist direction; some may be treated only as future NPC candidate references if still available.
- Keep version 0.1 art practical: readable single-frame assets and simple UI first, animation and polish second.
