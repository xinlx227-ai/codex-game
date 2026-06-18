class_name PrototypeInteractable
extends Area2D

signal focus_entered(interactable: PrototypeInteractable)
signal focus_exited(interactable: PrototypeInteractable)
signal interacted(interactable: PrototypeInteractable)

@export var prompt: String = "Inspect"
@export var dialogue_lines: PackedStringArray = []
@export var item_id: String = ""
@export var kind: String = "inspect"
@export var size: Vector2 = Vector2(28.0, 28.0)
@export var consumed_on_interact: bool = false

var can_interact: bool = true
var focused: bool = false


func _ready() -> void:
	add_to_group("interactables")
	_ensure_collision()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func activate() -> void:
	if not can_interact:
		return
	interacted.emit(self)


func consume() -> void:
	can_interact = false
	visible = false
	set_deferred("monitoring", false)
	set_deferred("monitorable", false)


func set_focused(value: bool) -> void:
	if focused == value:
		return
	focused = value
	queue_redraw()


func _on_body_entered(body: Node) -> void:
	if can_interact and body.is_in_group("player"):
		focus_entered.emit(self)


func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		focus_exited.emit(self)


func _ensure_collision() -> void:
	if get_node_or_null("CollisionShape2D") != null:
		return

	var collision_shape := CollisionShape2D.new()
	collision_shape.name = "CollisionShape2D"
	var rectangle := RectangleShape2D.new()
	rectangle.size = size
	collision_shape.shape = rectangle
	add_child(collision_shape)


func _draw() -> void:
	if not can_interact:
		return

	var outline := Color(1.0, 1.0, 1.0, 0.0)
	if focused:
		outline = Color(1.0, 0.95, 0.42, 0.9)

	match kind:
		"sign":
			draw_rect(Rect2(Vector2(-8.0, -18.0), Vector2(16.0, 12.0)), Color(0.62, 0.39, 0.18))
			draw_rect(Rect2(Vector2(-2.0, -6.0), Vector2(4.0, 20.0)), Color(0.38, 0.22, 0.1))
		"stone":
			draw_rect(Rect2(Vector2(-12.0, -8.0), Vector2(24.0, 17.0)), Color(0.43, 0.47, 0.48))
			draw_rect(Rect2(Vector2(-8.0, -13.0), Vector2(16.0, 8.0)), Color(0.52, 0.56, 0.57))
		"herb":
			draw_rect(Rect2(Vector2(-2.0, -8.0), Vector2(4.0, 15.0)), Color(0.24, 0.62, 0.25))
			draw_rect(Rect2(Vector2(-8.0, -2.0), Vector2(16.0, 5.0)), Color(0.34, 0.78, 0.32))
		"stick":
			draw_line(Vector2(-13.0, 8.0), Vector2(14.0, -8.0), Color(0.56, 0.32, 0.13), 4.0)
			draw_line(Vector2(3.0, -1.0), Vector2(12.0, -8.0), Color(0.41, 0.23, 0.09), 2.0)
		"chest":
			draw_rect(Rect2(Vector2(-13.0, -9.0), Vector2(26.0, 18.0)), Color(0.55, 0.31, 0.12))
			draw_rect(Rect2(Vector2(-13.0, -9.0), Vector2(26.0, 6.0)), Color(0.76, 0.52, 0.18))
		_:
			draw_rect(Rect2(-size * 0.35, size * 0.7), Color(0.7, 0.7, 0.7))

	if focused:
		draw_rect(Rect2(-size * 0.5, size), outline, false, 2.0)
