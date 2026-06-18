# PRD: Version 0.1 Opening Route

## Problem Statement

项目需要一个清晰、可执行、可交给不同 Agent 协作的 0.1 产品需求基准。

目前项目已经确认了核心方向：这是一款 2D 像素俯视角动作 RPG 探索游戏，玩家是从异世界醒来的旅人，核心乐趣是探索陌生幻想世界并逐渐理解它。战斗、剧情、成长和 UI 都服务于探索体验。

但项目也已经出现早期制作中常见的范围风险：

- 长期愿景包含城镇、区域、王都、职业、魔王线和开放探索，容易过早膨胀。
- 当前原型和文档之间存在部分不同步，例如玩家 HP、交互键、木棒命名、现有素材基准、QA 状态。
- 已经有森林、角色、敌人、木棒和 UI 参考素材，但当前原型仍主要使用脚本绘制占位图。
- 主负责人需要保持规划、布置、取舍和验收职能，具体程序、美术、UI、QA 执行应交给对应 Agent。

因此，0.1 需要被定义为一个窄范围、可验收、可移交执行的开场路线，而不是一个完整 RPG。

## Solution

0.1 版本交付一个 5-10 分钟的 Godot 可玩开场原型。

玩家从森林树下醒来，被本地镇上女孩发现并引导回镇上。过程中玩家会探索一小段森林主路，看到但不能进入岔路，检查少量环境物，获得一根粗糙旧木棒，击败第一只森林毛毛虫怪物，最后抵达镇口或镇广场。版本结束时，玩家应感到自己刚刚进入一个有人情、有规则、有危险和秘密的幻想世界，并想继续探索。

0.1 不证明项目已经是完整 RPG。0.1 只证明：

- 核心探索承诺成立。
- 玩家移动、镜头、碰撞和交互能支撑俯视角探索。
- NPC 软引导比硬教程更贴合项目气质。
- 简单战斗能作为探索中的危险和成长验证。
- 现有视觉素材能支撑一个更像游戏的早期原型。
- 不做大系统也能形成完整小体验。

## User Stories

1. As a player, I want to wake up under a tree in an unfamiliar forest, so that I immediately understand I am lost in a new world.
2. As a player, I want the opening to begin with movement and observation instead of lore exposition, so that I can enter the world through play.
3. As a player, I want to start with no original-world items, so that my vulnerability is clear.
4. As a player, I want to meet a local town girl early, so that the world feels inhabited and warm.
5. As a player, I want the town girl to guide me naturally, so that I know where to go without feeling pushed by a tutorial screen.
6. As a player, I want the town girl to feel like a local person, so that she is not just a tutorial UI in character form.
7. As a player, I want the town girl to warn me about danger without fighting for me, so that I still feel responsible for survival.
8. As a player, I want to move with stable eight-direction control, so that exploration feels precise.
9. As a player, I want movement to stop quickly when I release input, so that I can position myself near objects and enemies.
10. As a player, I want the camera to follow reliably, so that I can read paths, hazards, NPCs, and enemies.
11. As a player, I want the camera to show enough nearby environment, so that the forest feels explorable instead of cramped.
12. As a player, I want to inspect a few environmental details, so that the forest has everyday life and mystery.
13. As a player, I want the forest route to be short but believable, so that it feels like a real place rather than a tutorial corridor.
14. As a player, I want to see side branches that I cannot enter yet, so that I understand the world can open later.
15. As a player, I want the town girl to stop me from unsafe paths, so that boundaries feel story-driven.
16. As a player, I want branch blocking to happen through dialogue or positioning, so that it feels softer than invisible walls.
17. As a player, I want to receive a minimal Enter interaction hint, so that I understand how to inspect, talk, or pick up items.
18. As a player, I do not want constant proximity prompts, so that the screen stays quiet and exploration feels natural.
19. As a player, I want to find a rough wooden club before danger, so that the first weapon feels earned.
20. As a player, I want picking up the wooden club to unlock attack, so that the pickup immediately changes what I can do.
21. As a player, I want the wooden club to appear in a simple quick slot or equipment slot, so that I can see I have it.
22. As a player, I want to press J to attack with the wooden club, so that combat has a clear first action.
23. As a player, I want the attack to face my current direction, so that positioning matters.
24. As a player, I want attack range and cooldown to be readable, so that combat does not feel random.
25. As a player, I want the first enemy to be a slow forest caterpillar monster, so that the fight fits the forest and tutorial tone.
26. As a player, I want the enemy to approach, pause, attack, and recover, so that I can learn its pattern.
27. As a player, I want the first fight to be forgiving, so that I am taught rather than punished.
28. As a player, I want 10 HP in 0.1, so that the first fight has room for mistakes.
29. As a player, I want to see damage feedback, so that hits and mistakes are understandable.
30. As a player, I want defeat to be gentle in 0.1, so that the prototype does not become blocked by a death system.
31. As a player, I want dialogue to be advanced with Enter, so that interaction and conversation use a consistent key.
32. As a player, I want dialogue to show who is speaking, so that story beats are clear.
33. As a player, I want automatic dialogue triggers at important moments, so that the route can guide me without menus.
34. As a player, I want the UI to show only what matters, so that the opening remains focused.
35. As a player, I want health, wooden club state, dialogue, minimal hints, and version-end messaging, so that the 0.1 experience is readable.
36. As a player, I do not want a full menu, inventory, map, quest log, skill tree, or settings flow in 0.1, so that the opening does not become overloaded.
37. As a player, I want the existing forest art to appear in the prototype, so that the experience feels like a real game space.
38. As a player, I want the hero and town girl art to appear in the prototype, so that characters feel concrete.
39. As a player, I want the first enemy and wooden club art to appear in the prototype, so that combat objects are readable.
40. As a player, I want the UI to follow the existing warm pixel RPG style, so that it feels consistent with the world.
41. As the project owner, I want 0.1 to stay narrow, so that progress is visible and not swallowed by long-term RPG ambition.
42. As the project owner, I want the main forest route to be playable before large systems, so that the core promise is tested early.
43. As the project owner, I want side branches visible but closed, so that future expansion is implied without being built now.
44. As the project owner, I want existing assets treated as the 0.1 visual baseline, so that execution Agents stop debating first-pass style.
45. As the project owner, I want UI gaps explicitly called out, so that missing art can be requested instead of guessed around.
46. As the project owner, I want implementation delegated to specialist Agents, so that the producer remains focused on planning and review.
47. As the project owner, I want stale role notes refreshed before delegation, so that Agents do not act on outdated state.
48. As a Programmer Agent, I want the 0.1 scope to be explicit, so that I do not accidentally build full RPG systems.
49. As a Programmer Agent, I want a single high-level playable route as the integration seam, so that I can verify behavior through the player experience.
50. As a Programmer Agent, I want current confirmed inputs and rules listed, so that player HP, interaction, naming, and combat behavior are not ambiguous.
51. As an Art/UI/Audio Agent, I want to know which existing assets are baseline, so that I can prepare only the missing pieces.
52. As an Art/UI/Audio Agent, I want to know UI priorities, so that I do not spend time on menus, maps, or inventory panels.
53. As a Gameplay Designer Agent, I want first-combat tuning boundaries, so that the fight teaches without punishing.
54. As a QA Agent, I want a route-level acceptance test, so that I can test the prototype like a player instead of only checking scripts.

## Implementation Decisions

- The game is a 2D pixel top-down action RPG exploration game.
- The highest product promise is exploration of an unfamiliar fantasy world. Combat, story, UI, and growth systems serve that promise.
- Version 0.1 is one complete opening route, not a full RPG slice.
- Version 0.1 starts with the player waking under a forest tree and ends when the player reaches the town square or first safe town arrival point.
- The first NPC is a local town girl. She is a warm local anchor and guide, not a combat mentor, mysterious lore explainer, permanent navigation arrow, or forced romance route.
- The opening only communicates strangeness, vulnerability, lack of equipment, and immediate survival. It does not explain the crossing mechanism, original-world backstory, god/summoner setup, hero destiny, Demon King plot, or capital storyline.
- The forest route is functionally linear but should feel like a real forest edge. Side branches should be visible but blocked during 0.1.
- Side branches are blocked by NPC guidance, story reasons, and map layout rather than by unexplained invisible walls whenever possible.
- The existing opening forest image is the 0.1 map visual baseline.
- For 0.1, the forest image should be used as a whole background image with manually placed collision, triggers, interactables, character spawn points, enemy placement, and route boundaries.
- The forest should not be converted into a full TileMap in 0.1.
- The project should not build a map editor workflow in 0.1.
- The existing hero and town girl images are the 0.1 character visual baseline.
- Characters are integrated as single-frame sprites first. Full walking animation, attack animation, expression variants, and portrait systems are deferred.
- The existing wooden club image is the 0.1 first-weapon visual baseline.
- The first weapon is officially a rough wooden club, not a fresh wooden stick.
- The wooden club is an abandoned or rough forest object that gives the player reach without making them feel equipped like a trained warrior.
- The existing forest caterpillar image is the 0.1 first-enemy visual baseline.
- The first enemy is a forest caterpillar or larva-style monster. The forest slime remains a reserve weak enemy and is not part of the 0.1 main route.
- Player movement uses keyboard controls with stable eight-direction movement.
- Movement should be controlled, not slippery, with no noticeable inertia.
- The camera should follow the player reliably with light smoothing if it does not harm readability.
- Interaction uses Enter as the main confirm key.
- Constant proximity prompts are not part of 0.1. Teaching should happen through brief tutorial text or dialogue at relevant moments.
- Dialogue uses a simple dialogue box with speaker name and text progression through Enter.
- Dialogue supports NPC conversation, automatic trigger dialogue, branch-stop dialogue, and route-completion dialogue.
- Dialogue does not support branching choices, affection systems, portrait cut-ins, localization, or complex narrative tooling in 0.1.
- The player has 10 HP in 0.1.
- 0.1 includes health and damage feedback, but not a full death system.
- If the player reaches 0 HP, the prototype may reset the player to a nearby safe point or battle start area with a simple guidance line.
- The first combat uses only the wooden club basic attack.
- Attack input is J.
- The attack is directional based on the player's current facing.
- The attack should be short range, readable, and have a modest cooldown.
- The first enemy has 3 HP or equivalent to three wooden club hits.
- The first enemy moves at roughly 40%-55% of player speed.
- The first enemy attacks with approach, wind-up, strike, and recovery.
- Enemy attack damage is 1.
- The first fight is designed to teach timing and confidence, not to block progress.
- 0.1 includes a simple quick slot or equipment display that shows the wooden club after pickup.
- 0.1 does not include a full inventory, drag-and-drop equipment, item categories, item stacks, shops, materials, or multiple weapon switching.
- 0.1 UI includes health display, wooden club quick slot or equipment slot, dialogue box, minimal key prompts, and version-end message.
- 0.1 UI excludes main menu, pause menu, inventory screen, equipment details, map, quest log, settings, skill bar, experience bar, and currency UI.
- Existing UI reference images are style baselines, not a requirement to perfectly cut and reproduce every reference element.
- The project brain / producer role owns scope, milestones, task briefs, acceptance criteria, and review standards.
- Programmer, Art/UI/Audio, Gameplay Designer, and QA work can be delegated to specialist Agents.
- The producer should not act as default programmer, artist, UI implementer, or QA executor unless explicitly asked.
- The next execution step should synchronize confirmed rules and visual assets into the current prototype before adding any new systems.
- Stale role-status notes must be refreshed before delegation to avoid Agents acting on outdated assumptions.

## Testing Decisions

- The highest-value test seam for 0.1 is the complete playable route from forest awakening to town arrival.
- Tests should focus on external player-visible behavior rather than implementation details.
- A good 0.1 test proves that a player can complete the route without developer knowledge.
- QA should test the route in Godot through normal play, not by inspecting scripts alone.
- The main acceptance path is: wake under tree, meet town girl, explore main forest route, attempt or observe blocked side branches, receive danger cue, pick up wooden club, defeat caterpillar, reach town arrival, see 0.1 completion message.
- Movement testing should verify eight-direction movement, quick stop, diagonal normalization, collision sliding, and camera framing.
- Map testing should verify that the forest background, collision shapes, side boundaries, interactables, enemy placement, and exit trigger match the intended route.
- Interaction testing should verify that Enter triggers inspection, pickup, dialogue advance, and NPC/trigger dialogue where expected.
- Prompt testing should verify that there is no constant proximity prompt in normal exploration, while necessary tutorial hints still appear.
- Dialogue testing should verify speaker clarity, Enter progression, automatic trigger lines, branch-stop lines, first-combat guidance, and town-arrival conclusion.
- Combat testing should verify wooden club pickup, J attack, directional attack, cooldown, hit feedback, enemy damage, enemy wind-up, player damage, player HP 10, invulnerability or damage spacing, enemy defeat, and route unblock after victory.
- Failure testing should verify that reaching 0 HP does not hard-lock the prototype.
- UI testing should verify health display, wooden club quick slot/equipment display, dialogue box readability, minimal key hints, and version-end message.
- Visual integration testing should verify that existing forest, hero, town girl, wooden club, and caterpillar assets appear at readable scale.
- Regression testing should verify that visual replacement does not break the previously playable route.
- Scope testing should verify that no out-of-scope systems are accidentally introduced as part of 0.1.

## Out of Scope

- Full job/class system.
- Skill tree.
- Full inventory.
- Equipment management.
- Drag-and-drop item UI.
- Multiple weapons.
- Weapon durability.
- Consumables, shops, materials, or currency.
- Main menu.
- Pause menu.
- Settings menu.
- Quest log.
- Map screen.
- Experience bar.
- Save/load system.
- Full death screen or game-over flow.
- Advanced enemy variety.
- Random spawning.
- Second enemy in the main 0.1 route.
- Bosses.
- Dash, roll, stamina, parry, counter, combo, or charged attack.
- Large open world.
- Capital city.
- Demon King quest implementation.
- Original-world flashbacks.
- God, summoner, chosen hero, or crossing-mechanism exposition.
- Full town exploration.
- Full town NPC schedule or economy.
- Complete TileMap conversion.
- Map editor tooling.
- Full walking animation set.
- Attack animation set.
- Character expression variants.
- Dialogue portraits.
- Final polished art.
- Final music.
- Localization.

## Further Notes

- The 0.1 experience should feel like the first page of a larger travel adventure, not a mechanical test room.
- The town arrival should be a safe landing point, not a major climax.
- The ending should lightly suggest town life, human relationships, and forest mystery, but should not open the full main plot.
- The forest should mix everyday elements and mystery elements: town path, herbs, berries, firewood, signpost, broken stone tablet, glowing moss, unusual marks, and visible side routes.
- The town girl should remain grounded and local. Her long-term role can grow, but 0.1 should not reveal special identity or heavy destiny.
- The wooden club pickup is the first clear proof that interaction changes player capability.
- The first caterpillar fight is a teaching encounter, not a skill check.
- UI gaps should be raised by the producer as explicit requirements. Current likely UI needs are a usable HP display for 10 HP, a simple wooden club quick slot or equipment slot, a readable dialogue box, minimal key-hint treatment, and a version-end message style.
- If execution Agents need more detail, they should request it from the producer as task-specific clarification rather than expanding scope independently.
- Since no issue tracker configuration is currently present in the project context, this PRD is published as a local project document instead of an issue with a `ready-for-agent` label.
