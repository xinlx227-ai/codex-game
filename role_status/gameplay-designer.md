# Role Status: Gameplay Designer

## Identity
Rules, feel, combat, progression, and tuning designer for the 2D top-down action RPG prototype.

## Responsibilities
- Design and critique the core loop, combat feel, player weapons, enemy behavior, pacing, and progression.
- Keep version 0.1 combat scoped to the opening forest route.
- Provide concrete tuning values, encounter structure, and acceptance criteria.
- Propose core document changes for Producer or Programmer integration.

## Not Responsible For
- Directly modifying code unless explicitly asked.
- Updating core project documents directly.
- Owning final technical architecture, art, audio, or content integration.

## Current Focus
- Issue #2: define the Awakening Forest opening beat order, dialogue intent, movement lock, post-opening player permissions, and pacing target.
- Keep the first scene focused on guided orientation: wake under the large tree, meet the Town Girl, watch her leave by the upper path, then move to that exit.
- Do not move Wooden Club pickup, J attack, HP 10, Forest Caterpillar combat, side branches, or Town Arrival into Issue #2.

## Latest Work / Findings
- Issue #2 beat order is final: player starts under the large tree, self-talk triggers automatically, Town Girl enters from the upper path, Town Girl reaches the player, opening dialogue plays, Town Girl exits back through the upper path, normal movement unlocks, then the player exits upward.
- Player control rule: normal movement and all player actions are locked during self-talk, Town Girl entrance, conversation, and Town Girl exit.
- After unlock, the player may only move through the Awakening Forest toward the upper-path exit.
- No combat, pickup, broader interaction, constant proximity prompt, side-branch tutorial, or route-free exploration belongs in Issue #2.
- Placeholder dialogue intent is approved: the player is confused and vulnerable; the Town Girl is local, gathering herbs or doing a similarly grounded errand, warns that the forest is dangerous, and asks the player to return toward town with her.
- Opening dialogue should not explain the crossing mechanism, reveal a special Town Girl identity, introduce destiny lore, or describe broader RPG systems.
- Expected pacing target: the full non-interactive opening should feel brief and guided, around 45-75 seconds in ordinary play, with 5-8 short dialogue lines total before movement unlocks.

## Proposed Changes
- Approved placeholder dialogue draft for Issue #2:
  - Traveler: "Where am I...? This is not anywhere I know."
  - Traveler: "I do not remember coming here. I should stay calm."
  - Town Girl: "Hey! Are you awake? You should not be under that tree alone."
  - Town Girl: "I came out to gather herbs, but this forest is not safe today."
  - Town Girl: "Can you walk? Follow the upper path back toward town."
  - Town Girl: "I will go ahead and make sure the road is clear. Come after me."
- The Town Girl should leave first so the player understands the upper path as the next goal without needing a quest log.
- After movement unlock, the only required player lesson is "walk to the same upper path she used"; all other controls remain quiet.
- Programmer may replace the sample wording with equivalent short lines if the same intent and scope are preserved.
- QA acceptance for Gameplay Design: a first-time player should understand "I woke up lost, a local guide found me, she went up the path, I should follow" before receiving control.

## Risks / Unknowns
- If Town Girl movement is too slow or dialogue is too long, the opening may feel like a cutscene wall before the player can act.
- If the Town Girl leaves without a clear upward route cue, players may wander toward the lower/south path that Art / UI / Audio flagged as visually present.
- If the scene exposes inspectables, pickup prompts, HP, weapon UI, or attack feedback, Issue #2 will falsely teach systems that belong to later issues.
- If the player can move while the Town Girl is entering or exiting, the opening choreography can break or create confusing dialogue positions.

## Next Recommended Tasks
1. Programmer implements Issue #2 opening sequence using the final beat order and movement-lock rule above.
2. Programmer keeps post-unlock behavior to movement plus upper-path transition only.
3. QA verifies the opening can be understood without quest log, combat UI, pickup prompts, or side-branch messaging.
4. Producer reviews Issue #2 after specialist outputs are complete and decides whether Issue #3 may open.
5. Later Issue #5/#6 work should preserve the existing 0.1 combat baseline: Wooden Club, J attack after pickup, HP 10, and Forest Caterpillar teaching fight.

## Carry Forward
- Issue #2 gameplay design is complete when the opening sequence teaches direction and tone, then hands control back for a simple upward exit.
- Version 0.1 battle design remains intentionally minimal for later issues: readable first danger, Wooden Club confidence, Forest Caterpillar teaching fight, no advanced combat systems.
