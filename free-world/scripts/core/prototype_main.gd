extends Node2D

const PLAYER_SCRIPT := preload("res://scripts/player/player_controller.gd")
const TOWN_GIRL_SCRIPT := preload("res://scripts/npc/town_girl.gd")
const LARVA_SCRIPT := preload("res://scripts/enemies/forest_larva.gd")
const INTERACTABLE_SCRIPT := preload("res://scripts/interaction/prototype_interactable.gd")
const TRIGGER_SCRIPT := preload("res://scripts/interaction/prototype_trigger.gd")
const HUD_SCRIPT := preload("res://scripts/ui/prototype_hud.gd")

var world: Node2D
var player: PlayerController
var town_girl: TownGirl
var larva: ForestLarva
var hud: PrototypeHUD

var _nearby_interactables: Array[PrototypeInteractable] = []
var _current_interactable: PrototypeInteractable
var _first_enemy_defeated: bool = false
var _town_reached: bool = false


func _ready() -> void:
	_create_world()
	_create_player()
	_create_town_girl()
	_create_interactables()
	_create_triggers()
	_create_enemy()
	_create_hud()
	_wire_signals()
	call_deferred("_start_opening")


func _process(_delta: float) -> void:
	if hud == null or player == null:
		return

	player.set_input_enabled(not hud.is_dialogue_active())
	_update_current_interactable()


func _unhandled_input(event: InputEvent) -> void:
	if hud == null:
		return

	if _event_pressed(event, [KEY_E, KEY_ENTER]):
		if hud.is_dialogue_active():
			hud.advance_dialogue()
			get_viewport().set_input_as_handled()
			return

		if _current_interactable != null and is_instance_valid(_current_interactable):
			_current_interactable.activate()
			get_viewport().set_input_as_handled()


func _create_world() -> void:
	world = Node2D.new()
	world.name = "PrototypeWorld"
	add_child(world)

	_add_visual_rect("ForestGround", Vector2(470.0, 0.0), Vector2(1540.0, 520.0), Color(0.16, 0.33, 0.19), -20)
	_add_visual_rect("MainPath", Vector2(470.0, 6.0), Vector2(1240.0, 118.0), Color(0.52, 0.43, 0.24), -18)
	_add_visual_rect("StartClearing", Vector2(-70.0, 10.0), Vector2(190.0, 158.0), Color(0.28, 0.43, 0.24), -17)
	_add_visual_rect("NorthBranchPath", Vector2(338.0, -100.0), Vector2(82.0, 146.0), Color(0.46, 0.39, 0.23), -18)
	_add_visual_rect("SouthBranchPath", Vector2(520.0, 102.0), Vector2(88.0, 142.0), Color(0.46, 0.39, 0.23), -18)
	_add_visual_rect("TownSquareGround", Vector2(1268.0, 0.0), Vector2(360.0, 268.0), Color(0.45, 0.46, 0.34), -19)
	_add_visual_rect("TownSquarePath", Vector2(1215.0, 0.0), Vector2(260.0, 92.0), Color(0.62, 0.55, 0.39), -18)

	_add_solid_rect("NorthTreeWall", Vector2(470.0, -255.0), Vector2(1640.0, 156.0), Color(0.08, 0.22, 0.11))
	_add_solid_rect("SouthTreeWall", Vector2(470.0, 255.0), Vector2(1640.0, 156.0), Color(0.08, 0.22, 0.11))
	_add_solid_rect("WestTreeWall", Vector2(-330.0, 0.0), Vector2(170.0, 520.0), Color(0.08, 0.22, 0.11))
	_add_solid_rect("DeepNorthTrees", Vector2(340.0, -190.0), Vector2(148.0, 70.0), Color(0.08, 0.24, 0.12))
	_add_solid_rect("DeepSouthTrees", Vector2(520.0, 190.0), Vector2(154.0, 70.0), Color(0.08, 0.24, 0.12))
	_add_solid_rect("AwakeningTree", Vector2(-118.0, -44.0), Vector2(58.0, 72.0), Color(0.12, 0.28, 0.12))
	_add_solid_rect("PathStoneA", Vector2(275.0, -38.0), Vector2(34.0, 28.0), Color(0.31, 0.34, 0.34))
	_add_solid_rect("PathBushA", Vector2(705.0, -72.0), Vector2(38.0, 38.0), Color(0.11, 0.38, 0.15))
	_add_solid_rect("PathBushB", Vector2(875.0, 82.0), Vector2(42.0, 36.0), Color(0.11, 0.38, 0.15))
	_add_solid_rect("TownHouseNorth", Vector2(1294.0, -105.0), Vector2(116.0, 82.0), Color(0.48, 0.27, 0.17))
	_add_solid_rect("TownHouseSouth", Vector2(1350.0, 102.0), Vector2(126.0, 82.0), Color(0.48, 0.27, 0.17))


func _create_player() -> void:
	player = PLAYER_SCRIPT.new()
	player.name = "Player"
	player.global_position = Vector2(-70.0, 36.0)
	player.attack_requested.connect(_on_player_attack_requested)
	player.no_weapon_attack_requested.connect(_on_player_no_weapon_attack)
	player.health_changed.connect(_on_player_health_changed)
	player.defeated.connect(_on_player_defeated)
	world.add_child(player)


func _create_town_girl() -> void:
	town_girl = TOWN_GIRL_SCRIPT.new()
	town_girl.name = "TownGirlGuide"
	town_girl.global_position = Vector2(42.0, 28.0)
	town_girl.follow_target = player
	world.add_child(town_girl)


func _create_enemy() -> void:
	larva = LARVA_SCRIPT.new()
	larva.name = "ForestLarva"
	larva.global_position = Vector2(805.0, 26.0)
	larva.active = false
	larva.set_target(player)
	larva.defeated.connect(_on_larva_defeated)
	world.add_child(larva)


func _create_hud() -> void:
	hud = HUD_SCRIPT.new()
	hud.name = "PrototypeHUD"
	add_child(hud)
	hud.set_health(player.max_health, player.max_health)
	hud.set_weapon("Unarmed")
	hud.set_objective("Wake under the tree and follow the town girl.")


func _wire_signals() -> void:
	for node in get_tree().get_nodes_in_group("interactables"):
		if node is PrototypeInteractable:
			node.focus_entered.connect(_on_interactable_focus_entered)
			node.focus_exited.connect(_on_interactable_focus_exited)
			node.interacted.connect(_on_interactable_interacted)


func _create_interactables() -> void:
	_spawn_interactable(
		"TownSignpost",
		Vector2(145.0, -34.0),
		"sign",
		"E - Read sign",
		["Town road ahead. Forest branch paths are not safe today."]
	)
	_spawn_interactable(
		"BrokenStoneTablet",
		Vector2(246.0, 42.0),
		"stone",
		"E - Inspect tablet",
		["The broken tablet is older than the road. The marks are not town script."]
	)
	_spawn_interactable(
		"HerbPatch",
		Vector2(405.0, 50.0),
		"herb",
		"E - Inspect herbs",
		["Fresh herbs grow beside the used path. Someone from town must gather here often."]
	)
	_spawn_interactable(
		"WoodenStickPickup",
		Vector2(604.0, -18.0),
		"stick",
		"E - Pick up stick",
		["You pick up a wooden stick. It is rough, but it gives you reach."],
		Vector2(34.0, 28.0),
		"wooden_stick"
	)
	_spawn_interactable(
		"OldChest",
		Vector2(987.0, -50.0),
		"chest",
		"E - Inspect chest",
		["The old chest is stuck shut. It can wait until you are not being escorted home."]
	)


func _create_triggers() -> void:
	_spawn_trigger(
		"NorthBranchStop",
		Vector2(338.0, -110.0),
		"branch_stop",
		Vector2(92.0, 62.0),
		["Town Girl: Not that way. You just woke up, and deeper forest paths can wait."],
		Vector2(338.0, -40.0),
		false
	)
	_spawn_trigger(
		"SouthBranchStop",
		Vector2(520.0, 116.0),
		"branch_stop",
		Vector2(96.0, 64.0),
		["Town Girl: Stay on the road for now. The lower path loops toward monster nests."],
		Vector2(520.0, 44.0),
		false
	)
	_spawn_trigger(
		"DangerSenseTrigger",
		Vector2(520.0, 2.0),
		"danger",
		Vector2(72.0, 126.0),
		["The forest grows quiet.", "Traveler: I should find something I can use before going farther."],
		Vector2.ZERO,
		true
	)
	_spawn_trigger(
		"TownExitTrigger",
		Vector2(1110.0, 0.0),
		"town_exit",
		Vector2(70.0, 166.0),
		[],
		Vector2(1038.0, 0.0),
		false
	)


func _spawn_interactable(
	node_name: String,
	spawn_position: Vector2,
	kind: String,
	prompt: String,
	lines: Array,
	size: Vector2 = Vector2(30.0, 30.0),
	item_id: String = ""
) -> PrototypeInteractable:
	var interactable: PrototypeInteractable = INTERACTABLE_SCRIPT.new()
	interactable.name = node_name
	interactable.global_position = spawn_position
	interactable.kind = kind
	interactable.prompt = prompt
	interactable.dialogue_lines = _lines(lines)
	interactable.size = size
	interactable.item_id = item_id
	interactable.consumed_on_interact = item_id != ""
	world.add_child(interactable)
	return interactable


func _spawn_trigger(
	node_name: String,
	spawn_position: Vector2,
	kind: String,
	size: Vector2,
	lines: Array,
	return_position: Vector2,
	one_shot: bool
) -> PrototypeTrigger:
	var trigger: PrototypeTrigger = TRIGGER_SCRIPT.new()
	trigger.name = node_name
	trigger.global_position = spawn_position
	trigger.trigger_kind = kind
	trigger.size = size
	trigger.dialogue_lines = _lines(lines)
	trigger.return_position = return_position
	trigger.one_shot = one_shot
	trigger.triggered.connect(_on_trigger_triggered)
	world.add_child(trigger)
	return trigger


func _add_visual_rect(node_name: String, center: Vector2, size: Vector2, color: Color, z: int) -> Polygon2D:
	var polygon := Polygon2D.new()
	polygon.name = node_name
	polygon.position = center
	polygon.z_index = z
	polygon.color = color
	polygon.polygon = _rectangle_points(size)
	world.add_child(polygon)
	return polygon


func _add_solid_rect(node_name: String, center: Vector2, size: Vector2, color: Color) -> StaticBody2D:
	var body := StaticBody2D.new()
	body.name = node_name
	body.position = center

	var collision_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = size
	collision_shape.shape = rectangle
	body.add_child(collision_shape)

	var visual := Polygon2D.new()
	visual.color = color
	visual.polygon = _rectangle_points(size)
	body.add_child(visual)

	world.add_child(body)
	return body


func _rectangle_points(size: Vector2) -> PackedVector2Array:
	var half := size * 0.5
	return PackedVector2Array([
		Vector2(-half.x, -half.y),
		Vector2(half.x, -half.y),
		Vector2(half.x, half.y),
		Vector2(-half.x, half.y),
	])


func _lines(values: Array) -> PackedStringArray:
	var result := PackedStringArray()
	for value in values:
		result.append(str(value))
	return result


func _start_opening() -> void:
	hud.show_dialogue(_lines([
		"You wake beneath a forest tree with no familiar belongings.",
		"Town Girl: Hey, are you awake? You look lost. I can guide you back to town.",
		"Town Girl: Stay on the main path for now. The side paths are not safe."
	]))


func _event_pressed(event: InputEvent, keys: Array[int]) -> bool:
	if event is InputEventKey:
		var key_event := event as InputEventKey
		return key_event.pressed and not key_event.echo and (key_event.keycode in keys or key_event.physical_keycode in keys)
	return false


func _on_interactable_focus_entered(interactable: PrototypeInteractable) -> void:
	if interactable not in _nearby_interactables:
		_nearby_interactables.append(interactable)


func _on_interactable_focus_exited(interactable: PrototypeInteractable) -> void:
	_nearby_interactables.erase(interactable)
	if _current_interactable == interactable:
		_current_interactable.set_focused(false)
		_current_interactable = null
		hud.hide_prompt()


func _update_current_interactable() -> void:
	if hud.is_dialogue_active():
		if _current_interactable != null and is_instance_valid(_current_interactable):
			_current_interactable.set_focused(false)
		_current_interactable = null
		hud.hide_prompt()
		return

	var nearest: PrototypeInteractable = null
	var nearest_distance := INF
	for interactable in _nearby_interactables.duplicate():
		if not is_instance_valid(interactable) or not interactable.can_interact:
			_nearby_interactables.erase(interactable)
			continue
		var distance := player.global_position.distance_to(interactable.global_position)
		if distance < nearest_distance:
			nearest = interactable
			nearest_distance = distance

	if _current_interactable != nearest:
		if _current_interactable != null and is_instance_valid(_current_interactable):
			_current_interactable.set_focused(false)
		_current_interactable = nearest
		if _current_interactable != null:
			_current_interactable.set_focused(true)

	if _current_interactable != null:
		hud.show_prompt(_current_interactable.prompt)
	else:
		hud.hide_prompt()


func _on_interactable_interacted(interactable: PrototypeInteractable) -> void:
	if interactable.item_id == "wooden_stick":
		player.give_wooden_stick()
		hud.set_weapon("Wooden Stick")
		hud.set_objective("Defeat the forest larva and keep moving toward town.")
		larva.active = true
		interactable.consume()
		_nearby_interactables.erase(interactable)
		hud.show_dialogue(interactable.dialogue_lines)
		return

	hud.show_dialogue(interactable.dialogue_lines)


func _on_trigger_triggered(trigger: PrototypeTrigger, body: Node) -> void:
	if hud.is_dialogue_active():
		return

	match trigger.trigger_kind:
		"branch_stop":
			if body is Node2D:
				body.global_position = trigger.return_position
			hud.set_objective("Stay on the main forest route with the town girl.")
			hud.show_dialogue(trigger.dialogue_lines)
		"danger":
			trigger.mark_triggered()
			if not player.has_weapon:
				hud.set_objective("Find something useful before the first fight.")
				hud.show_dialogue(trigger.dialogue_lines)
		"town_exit":
			_handle_town_exit(trigger, body)


func _handle_town_exit(trigger: PrototypeTrigger, body: Node) -> void:
	if _town_reached:
		return

	if not _first_enemy_defeated:
		if body is Node2D:
			body.global_position = trigger.return_position
		hud.show_dialogue(_lines([
			"Town Girl: Wait. The larva is still on the road. We should make the path safe first."
		]))
		return

	_town_reached = true
	trigger.mark_triggered()
	player.global_position = Vector2(1248.0, 18.0)
	town_girl.global_position = Vector2(1210.0, 40.0)
	hud.set_objective("Version 0.1 route complete: town square reached.")
	hud.show_dialogue(_lines([
		"You step out of the forest and into the starting town square.",
		"Town Girl: Here we are. You can rest here while we figure out where you came from."
	]))


func _on_player_attack_requested(origin: Vector2, direction: Vector2, attack_range: float, damage: int) -> void:
	var hit_any := false
	for enemy in get_tree().get_nodes_in_group("enemies"):
		if not is_instance_valid(enemy) or not enemy.has_method("receive_hit"):
			continue
		var to_enemy: Vector2 = enemy.global_position - origin
		if to_enemy.length() > attack_range:
			continue
		if to_enemy.length_squared() > 0.0 and direction.dot(to_enemy.normalized()) < 0.15:
			continue
		enemy.receive_hit(damage, origin)
		hit_any = true

	if not hit_any:
		hud.show_notice("The stick cuts through empty air.", 0.7)


func _on_player_no_weapon_attack() -> void:
	hud.show_notice("You have nothing useful to swing yet.")


func _on_player_health_changed(current: int, maximum: int) -> void:
	if hud != null:
		hud.set_health(current, maximum)


func _on_player_defeated() -> void:
	player.revive_at(Vector2(650.0, -8.0))
	hud.show_dialogue(_lines([
		"The blow knocks you down, but the town girl pulls you back to your feet.",
		"Town Girl: Careful. Watch for the larva's pause before it attacks."
	]))


func _on_larva_defeated(_enemy: ForestLarva) -> void:
	_first_enemy_defeated = true
	hud.set_objective("The road is clear. Reach the town square.")
	hud.show_dialogue(_lines([
		"The forest larva stops moving.",
		"Town Girl: Good. The town gate is just ahead."
	]))
