# Next Work Plan

## Immediate Goal

Build version 0.1 as a playable Godot prototype:

```text
forest tree awakening
-> local town girl appears
-> guided forest exploration route
-> side branches stopped by NPC
-> wooden stick pickup
-> first forest monster fight
-> town square arrival
```

The prototype is complete when the player can play through this full flow in Godot.

## Local Tool Path

Godot has been downloaded locally:

```text
D:\developtool\Godot_v4.6.3-stable_win64.exe
```

Use this executable to create or open the project.

## Recommended Project File Structure

When the Godot project is created, use a structure close to this:

```text
codex-game/
  project.godot
  README.md
  docs/
    MEETING_SUMMARY_2026-06-15.md
    NEXT_WORK_PLAN.md
    PLACEHOLDER_ASSETS.md
    GAME_SPEC.md
    TASKS.md
    DECISIONS.md
  assets/
    placeholders/
    sprites/
      characters/
      enemies/
      items/
    tilesets/
      forest/
      town/
    ui/
    audio/
      sfx/
      music/
  scenes/
    main/
    player/
    npc/
    enemies/
    interactables/
    maps/
      forest/
      town/
    ui/
  scripts/
    player/
    npc/
    combat/
    interaction/
    inventory/
    dialogue/
    map/
    core/
  resources/
    items/
    dialogues/
    enemies/
    quests/
  tests/
```

This structure can be adjusted after the Godot project is actually created, but the main principle should stay:

- Scenes contain reusable game objects.
- Scripts contain behavior.
- Resources contain data.
- Assets contain images, tiles, audio, and UI.
- Docs contain planning and decisions.

## Work Split

### User Owns

- Map layout and world design.
- TileMap drawing and later map polish.
- Prop and item appearance.
- Forest branch ideas.
- Town square layout ideas.
- Final art replacement.
- Naming and tone decisions when needed.

### Codex Owns

- Godot project structure.
- Player controller.
- Camera follow.
- Collision setup.
- Interaction system.
- Dialogue system.
- Pickup and item system.
- Basic combat system.
- Enemy AI.
- Health and damage feedback.
- Trigger zones.
- Scene transitions.
- Placeholder asset tracking.
- Making systems editor-friendly for user-authored maps and props.

## Version 0.1 Systems

### Required

- Player movement.
- Player facing direction.
- Camera follow.
- Collision with map and objects.
- Interaction prompt.
- Inspectable object.
- Pickup object.
- Basic inventory or simple held item state.
- Wooden stick weapon.
- Basic attack.
- Health and damage.
- Forest monster larva AI.
- Dialogue box.
- Auto dialogue trigger.
- NPC follow or guided route behavior.
- NPC branch-stop trigger.
- Map exit trigger.
- Scene transition from forest to town.

### Nice To Have

- Simple save point.
- Basic menu.
- Footstep or attack sound effects.
- Simple item pickup popup.
- Hit flash and knockback.
- Debug overlay for triggers.

### Out Of Scope For Version 0.1

- Full job/class system.
- Full inventory with equipment slots.
- Skill tree.
- Capital city.
- Demon King quest implementation.
- Large open world.
- Complex quest log.
- Advanced enemy variety.
- Polished final art.
- Final music.

## Editor-Friendly Content Components

The systems should support these reusable scene types:

- `Interactable`
  - For signs, stones, herbs, berries, and inspectable objects.

- `Pickup`
  - For wooden stick, berries, keys, materials, and small items.

- `DialogueTrigger`
  - For automatic story lines when entering a region.

- `BranchStopTrigger`
  - For side-path areas where the town girl stops the player during the tutorial.

- `EnemySpawn`
  - For placing enemies on maps.

- `MapExit`
  - For changing from forest to town or other maps.

- `NPC`
  - For the local town girl and later town residents.

## Placeholder Asset Plan

Before implementation, create `docs/PLACEHOLDER_ASSETS.md` listing every temporary asset.

The first placeholder set should include:

- Player.
- Local town girl NPC.
- Forest monster larva.
- Forest ground tile.
- Forest path tile.
- Tree or forest boundary tile.
- Grass or bush.
- Stone.
- Wooden stick.
- Herb.
- Berry.
- Signpost.
- Broken stone tablet.
- Treasure chest.
- Town ground tile.
- Town path tile.
- Simple house exterior.
- Health UI.
- Interaction prompt UI.
- Dialogue box UI.

Placeholder assets should be easy to identify in the editor and in the running game.

Recommended naming:

```text
placeholder_player.png
placeholder_town_girl.png
placeholder_forest_larva.png
placeholder_wooden_stick.png
placeholder_forest_tiles.png
placeholder_town_tiles.png
```

## Tomorrow's Suggested Work Order

1. Open `D:\developtool\Godot_v4.6.3-stable_win64.exe`.
2. Create the Godot project in this repository.
3. Add the recommended folders.
4. Create placeholder asset tracking document.
5. Create a simple player scene.
6. Implement top-down movement and camera follow.
7. Create a very small test forest scene.
8. Add collision and basic interaction prompt.
9. Add one inspectable sign or stone.
10. Verify the game can run from Godot.

If time is short tomorrow, stop after player movement and a test forest scene. That is the best first technical milestone.

## First Technical Milestone

The first milestone is not combat. It is:

```text
Player can move around a simple forest test map with collision and camera follow.
```

Once movement and map collision feel good, interaction, dialogue, pickup, and combat can be added safely.
