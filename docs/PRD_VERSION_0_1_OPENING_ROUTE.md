# PRD: Version 0.1 Opening Route Execution Baseline

## Problem Statement

Version 0.1 needs a clear execution baseline for a small role-based Godot team. The project has enough confirmed direction to build a playable opening route, but the previous PRD language could be misread as a single forest-map route. That caused issue planning to drift toward squeezing awakening, guidance, side branches, pickup, combat, town arrival, and ending into one forest background.

The actual version 0.1 flow is a three-scene opening chain: Awakening Forest, Tutorial Forest, and Town Arrival. The PRD must now make that structure explicit so the Producer can split issues correctly, specialist roles can work within their boundaries, and QA can test the route like a player.

## Solution

Version 0.1 delivers a short, playable opening route that proves the game's exploration promise without becoming a full RPG slice.

The player begins in the Awakening Forest under a large tree. The player hears brief self-talk about being lost in an unfamiliar world. The Town Girl enters from the upper path, talks with the player, warns that the forest is dangerous, explains that she is out gathering herbs, and asks the player to return toward town with her. She then walks back toward the upper path and disappears at the scene exit. Only after this opening sequence does the player gain normal movement, with no combat, pickup, or broader interaction in the first scene.

The player follows the same upper path into the Tutorial Forest. This second scene contains the main tutorial content: visible side branches, path guidance, the Wooden Club pickup, the Forest Caterpillar teaching fight, post-fight side-branch blocking, and the return-to-town prompt. The Town Girl is present in the scene and functions as a local guide, not a combat helper.

The Forest Caterpillar is a main-route combat gate, not an optional side encounter. While it is alive, the player cannot enter other areas of the tutorial space; the route should either stay quiet or use a brief Town Girl safety line such as not leaving her alone in the forest. Only after the Forest Caterpillar is defeated should side-branch prompts appear when the player tries to enter other closed paths.

After the tutorial is complete, the Town Girl waits by the correct route exit and transitions with the player into Town Arrival. In the town arrival scene, she heads into town first and asks the player to follow. The player can move in a small safe arrival area, and entering the town point triggers the version 0.1 ending prompt.

The PRD remains the product baseline. GitHub issues remain the active execution briefs. Each issue should implement or validate one part of this scene chain instead of expanding into a full RPG system.

## User Stories

1. As a player, I want to start under a large tree in an unfamiliar forest, so that I immediately understand I am lost.
2. As a player, I want the opening to begin from an in-world situation, so that the game feels like a story I am entering rather than a menu.
3. As a player, I want brief self-talk at the start, so that I understand the protagonist is confused without receiving heavy lore.
4. As a player, I want the self-talk to avoid explaining the crossing mechanism, so that the mystery remains open.
5. As a player, I want to meet the Town Girl early, so that the world feels inhabited and warm.
6. As a player, I want the Town Girl to enter from the visible upper path, so that her arrival feels connected to the map.
7. As a player, I want the Town Girl to walk to my side before talking, so that she feels like a character in the world.
8. As a player, I want the Town Girl to ask why I am there, so that the first conversation reacts to the player's strange situation.
9. As a player, I want the Town Girl to warn that the forest is dangerous, so that returning toward town feels motivated.
10. As a player, I want the Town Girl to mention a simple local reason such as gathering herbs, so that she feels grounded.
11. As a player, I want the Town Girl to ask me to return with her, so that the first objective is clear without a quest log.
12. As a player, I want the Town Girl to leave through the upper path after the opening conversation, so that I know where to follow.
13. As a player, I want normal movement to unlock after the opening conversation, so that the first interactive action is clear.
14. As a player, I want the first scene to allow only movement after the opening, so that I am not distracted by combat or item systems too early.
15. As a player, I want to move to the upper path exit myself, so that the transition to the next scene feels earned.
16. As a player, I want the Tutorial Forest to be a separate scene, so that the combat and item tutorial has enough room.
17. As a player, I want the Tutorial Forest to show visible side branches, so that the world feels larger than the tutorial path.
18. As a player, I want the Forest Caterpillar to block the main passage until defeated, so that the first fight clearly owns the tutorial gate.
19. As a player, I want side-branch prompts to appear after the first fight when I try to leave the route, so that future exploration is teased without interrupting the combat lesson.
20. As a player, I want the Town Girl to stay local and helpful, so that she guides without becoming a UI marker.
21. As a player, I want the Town Girl not to fight for me, so that danger remains my responsibility.
22. As a player, I want to find a rough Wooden Club before danger, so that the first weapon feels earned in the forest.
23. As a player, I want picking up the Wooden Club to change what I can do, so that interaction has visible consequence.
24. As a player, I want the Wooden Club to appear in a minimal quick slot or equipment display, so that I know I have it.
25. As a player, I want Enter to advance dialogue and confirm interactions, so that the input language is consistent.
26. As a player, I want J to attack only after I have the Wooden Club, so that combat unlocks at the right moment.
27. As a player, I want the player to have 10 HP in version 0.1, so that the first fight allows mistakes.
28. As a player, I want the first enemy to be a Forest Caterpillar, so that the fight fits the forest tone.
29. As a player, I want the Forest Caterpillar to move slowly and telegraph attacks, so that I can learn timing.
30. As a player, I want the first fight to teach approach, attack, damage, and recovery, so that combat feels readable.
31. As a player, I want the first fight to be forgiving, so that the prototype teaches instead of blocking progress.
32. As a player, I want reaching 0 HP to recover gently, so that the route does not hard-lock.
33. As a player, I want damage and hit feedback, so that I understand what happened in combat.
34. As a player, I want the Town Girl to trigger return-to-town dialogue after the tutorial, so that I know the next goal.
35. As a player, I want the Town Girl to wait near the correct exit, so that the route direction is clear.
36. As a player, I want the Town Arrival scene to be separate from the forest scenes, so that reaching town feels like progress.
37. As a player, I want the Town Girl to enter town first, so that she remains part of the route conclusion.
38. As a player, I want a small moment of free movement before the end prompt, so that town arrival feels interactive.
39. As a player, I want entering the town point to trigger the version 0.1 ending prompt, so that the prototype has a clear end.
40. As a player, I want the UI to stay minimal, so that the opening route remains focused.
41. As a player, I want dialogue to show the speaker, so that conversations are easy to follow.
42. As a player, I want no constant proximity prompts during normal exploration, so that the screen stays quiet.
43. As a player, I want necessary hints to appear only at relevant moments, so that controls are taught without clutter.
44. As a player, I want existing character, item, enemy, and UI style baselines to appear where available, so that the prototype feels like a real game.
45. As the project owner, I want the PRD to define the scene chain clearly, so that issue planning does not drift back into a single-map route.
46. As the project owner, I want missing scene backgrounds to be owned by Art / UI / Audio, so that implementation does not silently replace them with permanent programmer placeholders.
47. As the project owner, I want version 0.1 to stay narrow, so that progress remains visible.
48. As the Producer, I want each issue to map to a scene contract or route capability, so that specialist agents can work independently.
49. As the Producer, I want to decide gates between issues, so that one incomplete phase does not leak into the next.
50. As an Art / UI / Audio Agent, I want to know which scenes need backgrounds and visual baselines, so that I can prepare only the necessary assets.
51. As a Gameplay Designer Agent, I want scene-specific pacing boundaries, so that tutorial content lands in the correct scene.
52. As a Programmer Agent, I want clear scene start and end conditions, so that implementation can verify transitions without guessing story intent.
53. As a QA Agent, I want a route-level acceptance path, so that I can test the prototype like a first-time player.
54. As all roles, we want out-of-scope systems listed clearly, so that version 0.1 does not expand into a full RPG slice.

## Implementation Decisions

- Version 0.1 is one complete opening route, not a full RPG slice.
- The opening route is a three-scene chain: Awakening Forest, Tutorial Forest, and Town Arrival.
- The existing `opening_forest.png` asset is the Awakening Forest visual baseline.
- The Tutorial Forest and Town Arrival require separate scene backgrounds. These missing backgrounds are Art / UI / Audio responsibilities, either provided by the project owner or produced by that role.
- The Producer owns scope, issue gates, acceptance criteria, and cross-role coordination.
- Specialist agents execute only their issue-assigned role sections.
- GitHub issues are the active task briefs. The PRD is the durable product baseline.

### Scene Contract: Awakening Forest

- Start state: the player stands under the large tree in the Awakening Forest.
- The player begins with no original-world items and no combat ability.
- Opening self-talk triggers automatically before normal movement.
- The self-talk communicates confusion, unfamiliarity, and vulnerability, but not the crossing mechanism or long-term plot.
- The Town Girl enters from the upper path, walks to the player, and starts the opening conversation.
- The opening conversation establishes that the forest is dangerous, that the Town Girl is a local person out gathering herbs or doing a similar errand, and that she wants the player to return toward town with her.
- After the conversation, the Town Girl walks back toward the upper path and disappears at the scene edge.
- Normal player movement unlocks after the Town Girl leaves.
- The player can only move in this scene after the opening sequence. Wooden Club pickup, side-branch tutorial, combat, and broader interaction belong later.
- End condition: the player reaches the upper path exit and transitions to the Tutorial Forest.

### Scene Contract: Tutorial Forest

- Start state: the player enters from the Awakening Forest route exit.
- The Town Girl is present in the scene as a guide, not a combat helper.
- The scene includes visible side branches or path cues that imply future exploration.
- The Wooden Club pickup happens in this scene before the first enemy danger.
- Picking up the Wooden Club unlocks J attack and updates the minimal quick slot or equipment display.
- The player has 10 HP for the first fight.
- The first enemy is the Forest Caterpillar, positioned as a main-route combat gate rather than an optional side encounter.
- While the Forest Caterpillar is alive, the player cannot enter other areas of the tutorial space. This block may be silent or use a brief Town Girl safety line, but it should not be treated as the normal side-branch prompt.
- The Forest Caterpillar teaches a simple readable combat loop: approach, wind-up, attack, recovery, and defeat.
- The first fight should be forgiving. Defeat should use Gentle Failure Recovery instead of a hard game-over.
- After the Forest Caterpillar is defeated, attempts to enter closed side branches can trigger the normal version 0.1 branch-stop prompt.
- Version 0.1 side branches remain closed after the fight through dialogue, positioning, story reason, or map layout.
- After the tutorial is complete, the Town Girl triggers or participates in return-to-town guidance.
- End condition: the Town Girl waits near the correct exit, and the player reaches that exit to transition to Town Arrival.

### Scene Contract: Town Arrival

- Start state: the player and Town Girl arrive near the town entrance or first safe town point.
- The Town Girl speaks briefly, heads into town first, and disappears or becomes unavailable beyond the version 0.1 boundary.
- The player can move in a small safe arrival area.
- Entering the town point triggers the version 0.1 ending prompt.
- The scene is a safe landing point, not full town exploration.
- End condition: the version 0.1 ending prompt is shown.

### Input, Dialogue, UI, And Combat Rules

- Movement uses stable eight-direction keyboard control.
- Movement should stop quickly when input is released.
- The camera follows the player reliably and keeps route-relevant information readable.
- Enter is the main confirm key for dialogue advancement and interaction confirmation.
- J is the Wooden Club attack key.
- The player cannot use J attack before obtaining the Wooden Club.
- Dialogue uses a simple dialogue box with speaker name and Enter progression.
- Dialogue supports automatic opening self-talk, Town Girl dialogue, branch-stop lines, tutorial guidance, return-to-town guidance, and town-arrival conclusion.
- Branch-stop lines should not compete with the combat gate. Before the Forest Caterpillar is defeated, the player is kept in the teaching space by the living monster or a brief Town Girl safety line; after it is defeated, branch-stop lines may appear when the player tries to enter closed side branches.
- Dialogue does not support branching choices, affection systems, portrait cut-ins, localization, or complex narrative tooling in version 0.1.
- Constant proximity prompts are not part of normal exploration in version 0.1.
- Minimal hints may appear at relevant moments to teach Enter, pickup, J attack, and route completion.
- Version 0.1 UI includes health display, Wooden Club quick slot or equipment display, dialogue box, minimal key hints, and version-end message.
- Version 0.1 UI excludes main menu, pause menu, full inventory, equipment details, map, quest log, settings, skill bar, experience bar, and currency UI.
- Existing UI references are style baselines, not a requirement to reproduce every reference element exactly.

### Role Responsibilities

- Producer: maintain PRD baseline, split issues, set acceptance criteria, review specialist output, and decide whether to move to the next issue.
- Art / UI / Audio: prepare or confirm scene backgrounds, character sprite baselines, item and enemy visuals, UI visual treatment, readable scale, transparency, and style consistency.
- Gameplay Designer: define pacing, route teaching order, combat feel, failure recovery, side-branch blocking rules, and tutorial dialogue intent.
- Programmer: implement scene flow, state gating, movement, collision, triggers, dialogue control, interaction, combat, UI wiring, asset integration, and technical validation.
- QA: test the full route and each scene contract from a player's perspective, report reproduction steps and severity, and protect scope.

## Testing Decisions

- The highest-value test seam is the full playable route from Awakening Forest start to the version 0.1 ending prompt.
- Tests should prioritize external player-visible behavior over implementation details.
- A successful route test proves that a first-time player can complete the route without developer knowledge.
- QA should test through normal play in Godot whenever possible.
- Scene-contract testing should verify each scene's start state, required beats, end condition, and out-of-scope exclusions.
- Awakening Forest testing should verify tree start, self-talk, Town Girl entrance, opening conversation, Town Girl exit, movement unlock, no combat or pickup, and transition to Tutorial Forest.
- Tutorial Forest testing should verify side-branch cues, Wooden Club pickup, quick slot or equipment update, J attack unlock, 10 HP, the Forest Caterpillar as a main-route combat gate, no premature normal branch-stop prompt while the caterpillar is alive, Forest Caterpillar defeat, damage feedback, Gentle Failure Recovery, post-fight side-branch blocking, return-to-town guidance, Town Girl waiting, and transition to Town Arrival.
- Town Arrival testing should verify Town Girl arrival dialogue, Town Girl entering town first, safe player movement, town point trigger, and version 0.1 ending prompt.
- Movement testing should verify eight-direction movement, quick stop, diagonal normalization, collision sliding, and camera framing.
- Interaction testing should verify Enter for dialogue advancement and interaction confirmation.
- Prompt testing should verify that normal exploration does not show constant proximity prompts while necessary tutorial hints still appear at relevant moments.
- Visual integration testing should verify that the Awakening Forest background, hero, Town Girl, Wooden Club, Forest Caterpillar, and required UI elements appear at readable scale.
- Scope testing should verify that no full RPG systems are introduced as part of version 0.1.
- Regression testing should verify that asset replacement or scene splitting does not break the route.

## Out of Scope

- Awakening animation for the player.
- Full walking animation sets.
- Attack animation sets.
- Character expression variants.
- Dialogue portraits.
- Branching dialogue choices.
- Affection, relationship, or romance systems.
- Full inventory.
- Drag-and-drop equipment.
- Multiple weapons.
- Weapon durability.
- Consumables, shops, materials, or currency.
- Main menu.
- Pause menu.
- Settings menu.
- Quest log.
- Map screen.
- Experience bar.
- Skill tree.
- Job or class system.
- Save/load system.
- Full death screen or game-over flow.
- Second enemy in the main version 0.1 route.
- Bosses.
- Dash, roll, stamina, parry, counter, combo, or charged attack.
- Random spawning.
- Full town exploration.
- Full town NPC schedule or economy.
- Capital city.
- Demon King quest implementation.
- Original-world flashbacks.
- God, summoner, chosen hero, or crossing-mechanism exposition.
- Complete TileMap conversion.
- Map editor tooling.
- Final polished art.
- Final music.
- Localization.

## Further Notes

- Version 0.1 should feel like the first page of a larger travel adventure, not a mechanical test room.
- The Town Girl should remain grounded and local. Her long-term role can grow later, but version 0.1 should not reveal special identity or heavy destiny.
- The opening only needs to communicate strangeness, vulnerability, immediate danger, and a warm local guide.
- The Tutorial Forest carries the first real gameplay teaching load. Do not move Wooden Club pickup, side branches, or first combat back into the Awakening Forest.
- Do not use normal side-branch prompts as the primary blocker before the Forest Caterpillar is defeated. The living Forest Caterpillar owns the pre-fight gate on the main route.
- After the Forest Caterpillar is defeated, side-branch prompts can redirect the player if they try to leave the intended route.
- Town Arrival should feel like a safe landing point, not a major climax.
- Issue planning should follow the scene chain and role boundaries in this PRD.
- If an execution issue conflicts with this PRD, the Producer should rewrite the issue before assigning specialist work.
