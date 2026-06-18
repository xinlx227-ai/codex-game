# Placeholder Assets

This file tracks temporary prototype visuals so they are not mistaken for final art.

## Current Approach

Version 0.1 uses script-drawn placeholders instead of imported PNG files. The visuals are intentionally simple, high-contrast shapes that can be replaced later by pixel art under `free-world/assets/placeholders/` or final asset folders.

## Placeholder List

- Player: blue body drawn by `free-world/scripts/player/player_controller.gd`.
- Local town girl: pink body drawn by `free-world/scripts/npc/town_girl.gd`.
- Forest monster larva: green body drawn by `free-world/scripts/enemies/forest_larva.gd`.
- Forest ground tile: large green rectangles in `free-world/scripts/core/prototype_main.gd`.
- Forest path tile: brown path rectangles in `free-world/scripts/core/prototype_main.gd`.
- Tree or forest boundary tile: dark green collision rectangles in `free-world/scripts/core/prototype_main.gd`.
- Grass or bush: small green collision rectangles in `free-world/scripts/core/prototype_main.gd`.
- Stone: gray collision and interactable rectangles.
- Wooden stick: brown line placeholder in `PrototypeInteractable`.
- Herb: green interactable placeholder in `PrototypeInteractable`.
- Berry: not placed yet.
- Signpost: brown interactable placeholder in `PrototypeInteractable`.
- Broken stone tablet: gray interactable placeholder in `PrototypeInteractable`.
- Treasure chest: brown interactable placeholder in `PrototypeInteractable`.
- Town ground tile: muted town-square rectangles in `free-world/scripts/core/prototype_main.gd`.
- Town path tile: light path rectangle in `free-world/scripts/core/prototype_main.gd`.
- Simple house exterior: brown collision rectangles in `free-world/scripts/core/prototype_main.gd`.
- Health UI: text HUD in `free-world/scripts/ui/prototype_hud.gd`.
- Interaction prompt UI: text prompt in `free-world/scripts/ui/prototype_hud.gd`.
- Dialogue box UI: panel and label in `free-world/scripts/ui/prototype_hud.gd`.

## Replacement Notes

- Keep prototype filenames obvious, for example `placeholder_player.png`, `placeholder_town_girl.png`, and `placeholder_forest_larva.png`.
- Preserve 16x16 tile assumptions for ground/path/boundary work.
- Preserve player and NPC approximate size around 24x32 or 32x32.
- Replace script-drawn placeholders one object at a time after the playable route is stable.
