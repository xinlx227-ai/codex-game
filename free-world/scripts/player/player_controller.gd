class_name PlayerController
extends CharacterBody2D

signal attack_requested(origin: Vector2, direction: Vector2, attack_range: float, damage: int)
signal health_changed(current: int, maximum: int)
signal defeated
signal no_weapon_attack_requested

@export var move_speed: float = 115.0
@export var max_health: int = 5
@export var attack_range: float = 38.0
@export var attack_damage: int = 1

var facing: Vector2 = Vector2.DOWN
var has_weapon: bool = false
var input_enabled: bool = true

var _health: int = max_health
var _attack_cooldown: float = 0.0
var _attack_flash_timer: float = 0.0
var _hurt_timer: float = 0.0
var _invulnerable_timer: float = 0.0


func _ready() -> void:
	add_to_group("player")
	_health = max_health
	_ensure_collision()
	_ensure_camera()
	health_changed.emit(_health, max_health)


func _physics_process(delta: float) -> void:
	_attack_cooldown = max(_attack_cooldown - delta, 0.0)
	_attack_flash_timer = max(_attack_flash_timer - delta, 0.0)
	_hurt_timer = max(_hurt_timer - delta, 0.0)
	_invulnerable_timer = max(_invulnerable_timer - delta, 0.0)

	if not input_enabled:
		velocity = Vector2.ZERO
		move_and_slide()
		queue_redraw()
		return

	var input_vector := _read_movement()
	if input_vector.length_squared() > 0.0:
		facing = input_vector.normalized()

	velocity = input_vector * move_speed
	move_and_slide()
	queue_redraw()


func _unhandled_input(event: InputEvent) -> void:
	if not input_enabled:
		return

	if _event_pressed(event, [KEY_SPACE, KEY_J]):
		_try_attack()
		get_viewport().set_input_as_handled()


func give_wooden_stick() -> void:
	has_weapon = true


func take_damage(amount: int, source_position: Vector2) -> void:
	if _invulnerable_timer > 0.0 or amount <= 0:
		return

	_health = max(_health - amount, 0)
	_hurt_timer = 0.22
	_invulnerable_timer = 0.65
	health_changed.emit(_health, max_health)

	var push_direction := (global_position - source_position).normalized()
	if push_direction.length_squared() > 0.0:
		move_and_collide(push_direction * 12.0)

	if _health <= 0:
		defeated.emit()


func revive_at(spawn_position: Vector2) -> void:
	global_position = spawn_position
	_health = max_health
	_hurt_timer = 0.0
	_invulnerable_timer = 0.7
	health_changed.emit(_health, max_health)


func set_input_enabled(enabled: bool) -> void:
	input_enabled = enabled
	if not enabled:
		velocity = Vector2.ZERO


func _try_attack() -> void:
	if _attack_cooldown > 0.0:
		return

	_attack_cooldown = 0.32
	if not has_weapon:
		no_weapon_attack_requested.emit()
		return

	_attack_flash_timer = 0.12
	attack_requested.emit(global_position, facing.normalized(), attack_range, attack_damage)
	queue_redraw()


func _read_movement() -> Vector2:
	var result := Vector2.ZERO
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		result.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		result.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		result.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		result.y += 1.0
	return result.normalized()


func _event_pressed(event: InputEvent, keys: Array[int]) -> bool:
	if event is InputEventKey:
		var key_event := event as InputEventKey
		return key_event.pressed and not key_event.echo and (key_event.keycode in keys or key_event.physical_keycode in keys)
	return false


func _ensure_collision() -> void:
	if get_node_or_null("CollisionShape2D") != null:
		return

	var collision_shape := CollisionShape2D.new()
	collision_shape.name = "CollisionShape2D"
	collision_shape.position = Vector2(0.0, 5.0)
	var rectangle := RectangleShape2D.new()
	rectangle.size = Vector2(15.0, 20.0)
	collision_shape.shape = rectangle
	add_child(collision_shape)


func _ensure_camera() -> void:
	if get_node_or_null("Camera2D") != null:
		return

	var camera := Camera2D.new()
	camera.name = "Camera2D"
	camera.zoom = Vector2(2.0, 2.0)
	camera.limit_left = -260
	camera.limit_top = -210
	camera.limit_right = 1500
	camera.limit_bottom = 220
	camera.enabled = true
	add_child(camera)
	camera.make_current()


func _draw() -> void:
	var body_color := Color(0.22, 0.45, 0.95)
	if _hurt_timer > 0.0:
		body_color = Color(1.0, 0.32, 0.32)

	draw_rect(Rect2(Vector2(-10.0, 9.0), Vector2(20.0, 5.0)), Color(0.0, 0.0, 0.0, 0.24))
	draw_rect(Rect2(Vector2(-8.0, -13.0), Vector2(16.0, 23.0)), body_color)
	draw_rect(Rect2(Vector2(-6.0, -21.0), Vector2(12.0, 10.0)), Color(0.95, 0.74, 0.52))
	draw_rect(Rect2(facing.normalized() * 8.0 - Vector2(2.0, 2.0), Vector2(4.0, 4.0)), Color(1.0, 1.0, 1.0))

	if has_weapon:
		var hand := facing.normalized() * 12.0
		draw_line(hand, hand + facing.normalized() * 10.0, Color(0.56, 0.32, 0.13), 3.0)

	if _attack_flash_timer > 0.0:
		var direction := facing.normalized()
		draw_line(direction * 12.0, direction * attack_range, Color(1.0, 0.95, 0.46), 5.0)
