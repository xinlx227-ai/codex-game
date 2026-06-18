class_name ForestLarva
extends CharacterBody2D

signal defeated(enemy: ForestLarva)

enum LarvaState {
	IDLE,
	CHASE,
	WINDUP,
	RECOVER,
	DEAD
}

@export var active: bool = false
@export var max_health: int = 3
@export var move_speed: float = 52.0
@export var detection_radius: float = 170.0
@export var attack_range: float = 26.0
@export var attack_damage: int = 1
@export var windup_time: float = 0.42
@export var recovery_time: float = 0.55

var target: Node2D

var _health: int = max_health
var _state: LarvaState = LarvaState.IDLE
var _state_timer: float = 0.0
var _hurt_timer: float = 0.0


func _ready() -> void:
	add_to_group("enemies")
	_health = max_health
	_ensure_collision()


func set_target(new_target: Node2D) -> void:
	target = new_target


func _physics_process(delta: float) -> void:
	_hurt_timer = max(_hurt_timer - delta, 0.0)

	if not active or _state == LarvaState.DEAD:
		velocity = Vector2.ZERO
		move_and_slide()
		queue_redraw()
		return

	if target == null or not is_instance_valid(target):
		velocity = Vector2.ZERO
		move_and_slide()
		return

	var to_target := target.global_position - global_position
	var distance := to_target.length()

	match _state:
		LarvaState.IDLE:
			velocity = Vector2.ZERO
			if distance <= detection_radius:
				_state = LarvaState.CHASE
		LarvaState.CHASE:
			if distance <= attack_range:
				_start_windup()
			else:
				velocity = to_target.normalized() * move_speed
		LarvaState.WINDUP:
			velocity = Vector2.ZERO
			_state_timer -= delta
			if _state_timer <= 0.0:
				_strike()
				_state = LarvaState.RECOVER
				_state_timer = recovery_time
		LarvaState.RECOVER:
			velocity = Vector2.ZERO
			_state_timer -= delta
			if _state_timer <= 0.0:
				_state = LarvaState.CHASE
		LarvaState.DEAD:
			velocity = Vector2.ZERO

	move_and_slide()
	queue_redraw()


func receive_hit(amount: int, source_position: Vector2) -> void:
	if _state == LarvaState.DEAD:
		return

	_health = max(_health - amount, 0)
	_hurt_timer = 0.18
	var push_direction := (global_position - source_position).normalized()
	if push_direction.length_squared() > 0.0:
		move_and_collide(push_direction * 10.0)

	if _health <= 0:
		_die()


func _start_windup() -> void:
	_state = LarvaState.WINDUP
	_state_timer = windup_time


func _strike() -> void:
	if target == null or not is_instance_valid(target):
		return
	if global_position.distance_to(target.global_position) <= attack_range + 8.0 and target.has_method("take_damage"):
		target.take_damage(attack_damage, global_position)


func _die() -> void:
	_state = LarvaState.DEAD
	active = false
	visible = false
	defeated.emit(self)
	queue_free()


func _ensure_collision() -> void:
	if get_node_or_null("CollisionShape2D") != null:
		return

	var collision_shape := CollisionShape2D.new()
	collision_shape.name = "CollisionShape2D"
	var rectangle := RectangleShape2D.new()
	rectangle.size = Vector2(20.0, 14.0)
	collision_shape.shape = rectangle
	add_child(collision_shape)


func _draw() -> void:
	if _state == LarvaState.DEAD:
		return

	var body_color := Color(0.42, 0.78, 0.34)
	if not active:
		body_color = Color(0.26, 0.42, 0.22)
	if _state == LarvaState.WINDUP:
		body_color = Color(0.95, 0.54, 0.24)
	if _hurt_timer > 0.0:
		body_color = Color(1.0, 0.2, 0.2)

	draw_rect(Rect2(Vector2(-12.0, 5.0), Vector2(24.0, 5.0)), Color(0.0, 0.0, 0.0, 0.24))
	draw_rect(Rect2(Vector2(-10.0, -8.0), Vector2(20.0, 16.0)), body_color)
	draw_rect(Rect2(Vector2(4.0, -4.0), Vector2(3.0, 3.0)), Color(0.05, 0.05, 0.05))
