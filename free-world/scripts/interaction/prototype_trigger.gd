class_name PrototypeTrigger
extends Area2D

signal triggered(trigger: PrototypeTrigger, body: Node)

@export var trigger_kind: String = "dialogue"
@export var dialogue_lines: PackedStringArray = []
@export var size: Vector2 = Vector2(64.0, 64.0)
@export var return_position: Vector2 = Vector2.ZERO
@export var one_shot: bool = true
@export var debug_visible: bool = true

var active: bool = true


func _ready() -> void:
	_ensure_collision()
	body_entered.connect(_on_body_entered)


func mark_triggered() -> void:
	if one_shot:
		active = false
		set_deferred("monitoring", false)
		queue_redraw()


func _on_body_entered(body: Node) -> void:
	if not active:
		return
	if body.is_in_group("player"):
		triggered.emit(self, body)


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
	if not debug_visible or not active:
		return

	var color := Color(0.5, 0.7, 1.0, 0.16)
	if trigger_kind == "branch_stop":
		color = Color(1.0, 0.32, 0.28, 0.18)
	elif trigger_kind == "town_exit":
		color = Color(0.28, 0.85, 0.62, 0.18)
	elif trigger_kind == "danger":
		color = Color(1.0, 0.74, 0.2, 0.15)

	draw_rect(Rect2(-size * 0.5, size), color, true)
	draw_rect(Rect2(-size * 0.5, size), Color(color.r, color.g, color.b, 0.5), false, 1.0)
