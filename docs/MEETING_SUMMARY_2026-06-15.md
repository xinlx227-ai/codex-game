# Meeting Summary - 2026-06-15

## Project Direction

This project is a 2D pixel top-down action RPG exploration game.

The player is a traveler from another world. The game begins when the player wakes up under a tree near the edge of a forest, with no items from their original world. A local town girl finds the player and guides them back to town. The opening route teaches exploration first, with light story and light combat mixed in.

The long-term game direction is world exploration. The player will travel from the starting town to wider regions, eventually reaching the capital, taking on larger quests, facing the Demon King storyline, and continuing into a freer open-world structure.

## Core Experience Promise

The player is a traveler from another world who explores, fights, grows, and learns about an unfamiliar fantasy world, starting from a forest awakening and gradually moving toward towns, regions, the capital, and larger mysteries.

The main pleasure should come from exploring the world. Combat, story, quests, and character growth support that exploration.

## Game Type And View

- Genre: top-down 2D pixel action RPG exploration.
- View: top-down, similar in spatial feeling to Stardew Valley, but not a farming or management game.
- Core pillars:
  - World exploration.
  - Real-time action combat.
  - Character growth and future job/class routes.

## Minimum Playable Loop

The basic loop is:

```text
Start from a safe point
-> enter an area
-> explore roads, resources, events, enemies, and secrets
-> experience light combat or interactions
-> gain rewards, clues, items, or progress
-> unlock the next route or return to town
```

The first playable loop is the opening forest route:

```text
Wake under a tree
-> meet the local town girl
-> explore the forest edge
-> see but cannot enter side branches yet
-> find a wooden stick
-> defeat a forest monster larva
-> reach the town square
```

## Engine And Tools

- Engine: Godot stable 4.6.x.
- Language: GDScript.
- Target first platform: Windows PC prototype.
- Project style: serious indie game route, not just a browser sketch.
- Art style: clear adventure pixel art.
- Content workflow: mixed configuration.
  - Maps and object placement are done in Godot scenes.
  - Items, dialogues, enemies, and reusable content use Godot Resource files or editor-configurable data.
  - Code should provide reusable systems so content can be placed without rewriting logic each time.

## Combat Direction

Combat should be steady and readable.

- Real-time top-down action combat.
- Movement should feel controlled, not slippery.
- Basic attack should have clear direction and range.
- Enemies should have visible anticipation before attacking.
- Dash or short movement defense can exist later, but should not become spammy.
- Combat exists as danger and growth validation during exploration, not as the only core loop.

For the opening prototype:

- The player starts unarmed.
- Before the first fight, an automatic line appears, such as: "Let me think if there is anything I can use."
- The player finds and picks up a wooden stick.
- The first enemy is a forest monster larva.
- The town girl does not fight for the player. She warns and reacts.

## Art Specs

Chosen direction: clear adventure pixel art.

- Tile size: 16x16.
- Player and NPC size: around 24x32 or 32x32.
- Small enemies: 16x16 to 32x32.
- Larger enemies or bosses: 48x48 or larger.
- Display should use integer scaling and preserve sharp pixels.

The first version may use placeholder art. All placeholder art must be obvious and easy to replace.

Placeholder rules:

- Store placeholder assets under `assets/placeholders/`.
- Use clear file names such as `placeholder_player.png`.
- Use visible labels or simple high-contrast shapes where useful.
- Track placeholder assets in a document so they are not mistaken for final art.

## Map Design Direction

The first forest should be a complete map, not a disposable tutorial corridor.

During the opening tutorial, only one route is available:

```text
tree awakening point -> forest main route -> town entrance -> town square
```

The player can see side branches, but the local town girl stops the player if they try to go there during the tutorial.

The main reason for stopping the player is that the player just woke up and is in poor condition. Secondary reasons are that the deeper forest has monsters and some areas have local taboos.

After reaching town and completing the initial setup, the forest can later open for return exploration.

## Opening Prototype Flow

1. Tree Awakening
   - The player wakes under a large tree near the forest edge.
   - The player has no items from the original world.
   - The player can move, inspect nearby details, and begin understanding the environment.

2. Local Town Girl Appears
   - She is a nearby town girl, not a combat mentor and not obviously mysterious at first.
   - She finds the player while doing a normal errand such as gathering herbs or passing near the forest edge.
   - She treats the player as injured, lost, or possibly confused.
   - She decides to guide the player back to town.

3. First Exploration Segment
   - The forest edge should show both everyday life and mystery.
   - Everyday elements: herbs, berries, firewood, town signpost, used path.
   - Mystery elements: broken stone tablet, strange symbols, glowing moss, unusual marks.

4. Branch Stop
   - If the player tries to enter side paths, the girl calls them back.
   - Branches may include deep forest, old shrine, broken bridge, abandoned camp, or strange stone area.

5. Wooden Stick Pickup
   - Before the first enemy, the player senses danger.
   - The player receives an automatic line about finding something useful.
   - The player must pick up a wooden stick from the nearby area.

6. First Combat
   - Enemy: forest monster larva.
   - It should be small, slow, and readable.
   - It approaches, pauses, attacks, then has recovery.
   - The player learns basic attack and damage feedback.

7. Town Square Arrival
   - The player exits the forest and reaches the starting town square.
   - The town square is the first safe hub.
   - Version 0.1 ends after reaching the town square.

## Long-Term Story Direction

The early tone is warm travel adventure. Later, the story can gradually reveal that the apparently standard capital and Demon King quest has deeper truth behind it.

Recommended structure:

```text
Early game: warm travel, town, forest, roads, basic tasks.
Middle game: different regions, local stories, job/class routes, capital clues.
Late game: capital, Demon King quest, truth behind the conflict.
Postgame: freer exploration, hidden regions, advanced jobs, strong enemies, side endings.
```

## Current Decisions

- The game is not a farming sim.
- The core is exploration of the world.
- The player is a traveler from another world.
- The player starts with no original-world items.
- The first NPC is a local town girl with a younger-sister-like role.
- The first area is a forest map that can later be revisited.
- The tutorial uses NPC soft guidance instead of invisible hard blocking wherever possible.
- The first weapon is a wooden stick picked up by the player.
- The first enemy is a forest monster larva.
- Version 0.1 ends at the town square.
