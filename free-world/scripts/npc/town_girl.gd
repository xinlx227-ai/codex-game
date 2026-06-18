class_name TownGirl
extends CharacterBody2D

@export var move_speed: float = 92.0
@export var keep_distance: float = 48.0
@export var follow_offset: Vector2 = Vector2(-36.0, 24.0)

var follow_target: Node2D
var follow_enabled: bool = true


func _ready() -> void:
	add_to_group("guide_npc")


func _physics_process(_delta: float) -> void:
	if not follow_enabled or follow_target == null or not is_instance_valid(follow_target):
		velocity = Vector2.ZERO
		move_and_slide()
		return

	var desired_position := follow_target.global_position + follow_offset
	var to_target := desired_position - global_position
	if to_target.length() > keep_distance:
		velocity = to_target.normalized() * move_speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(Vector2(-9.0, 9.0), Vector2(18.0, 5.0)), Color(0.0, 0.0, 0.0, 0.22))
	draw_rect(Rect2(Vector2(-8.0, -13.0), Vector2(16.0, 23.0)), Color(0.86, 0.38, 0.58))
	draw_rect(Rect2(Vector2(-6.0, -21.0), Vector2(12.0, 10.0)), Color(0.98, 0.75, 0.55))
	draw_rect(Rect2(Vector2(-8.0, -24.0), Vector2(16.0, 5.0)), Color(0.26, 0.15, 0.08))
