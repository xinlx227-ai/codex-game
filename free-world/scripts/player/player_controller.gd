class_name PlayerController
extends CharacterBody2D

signal attack_requested(origin: Vector2, direction: Vector2, attack_range: float, damage: int)
signal health_changed(current: int, maximum: int)
signal defeated
signal no_weapon_attack_requested

const SPRITESHEET_PATH := "res://assets/sprites/characters/player/hero_otherworld_8dir_walk_6frame.png"
const IDLE_SPRITESHEET_PATH := "res://assets/sprites/characters/player/hero_otherworld_8dir_idle.png"
const FRAME_COLUMNS := 6
const FRAME_ROWS := 8
const IDLE_FRAME_COLUMNS := 1
const IDLE_FRAME_ROWS := 8
const JOG_START_COLUMN := 0
const JOG_FRAME_COUNT := 6
const JOG_FPS := 10.0
const JOG_TO_IDLE_VISUAL_SCALE := 0.968
const DIRECTION_NAMES := [
	"east",
	"northeast",
	"north",
	"northwest",
	"west",
	"southwest",
	"south",
	"southeast",
]

@export var move_speed: float = 115.0
@export var max_health: int = 5
@export var attack_range: float = 38.0
@export var attack_damage: int = 1

var facing: Vector2 = Vector2.DOWN
var has_weapon: bool = false
var input_enabled: bool = true
var attack_enabled: bool = true

var _world_bounds: Rect2 = Rect2()
var _visual_height: float = 150.0
var _sprite: AnimatedSprite2D
var _health: int = max_health
var _attack_cooldown: float = 0.0
var _attack_flash_timer: float = 0.0
var _hurt_timer: float = 0.0
var _invulnerable_timer: float = 0.0


func _ready() -> void:
	add_to_group("player")
	_health = max_health
	_ensure_sprite()
	_ensure_collision()
	health_changed.emit(_health, max_health)


func _physics_process(delta: float) -> void:
	_attack_cooldown = max(_attack_cooldown - delta, 0.0)
	_attack_flash_timer = max(_attack_flash_timer - delta, 0.0)
	_hurt_timer = max(_hurt_timer - delta, 0.0)
	_invulnerable_timer = max(_invulnerable_timer - delta, 0.0)

	if not input_enabled:
		velocity = Vector2.ZERO
		move_and_slide()
		_update_animation(Vector2.ZERO)
		return

	var input_vector := _read_movement()
	var is_moving := input_vector.length_squared() > 0.0
	if is_moving:
		facing = input_vector.normalized()

	velocity = input_vector * move_speed
	move_and_slide()
	_clamp_to_world_bounds()
	_update_animation(input_vector)


func _unhandled_input(event: InputEvent) -> void:
	if not input_enabled or not attack_enabled:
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
		_update_animation(Vector2.ZERO)


func set_world_bounds(bounds: Rect2) -> void:
	_world_bounds = bounds
	_clamp_to_world_bounds()


func set_visual_height(height: float) -> void:
	_visual_height = max(height, 1.0)
	_apply_sprite_scale()
	_ensure_collision()


func _try_attack() -> void:
	if _attack_cooldown > 0.0:
		return

	_attack_cooldown = 0.32
	if not has_weapon:
		no_weapon_attack_requested.emit()
		return

	_attack_flash_timer = 0.12
	attack_requested.emit(global_position, facing.normalized(), attack_range, attack_damage)


func _read_movement() -> Vector2:
	var horizontal := 0.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		horizontal -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		horizontal += 1.0

	var vertical := 0.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		vertical -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		vertical += 1.0

	var input_vector := Vector2(horizontal, vertical)
	if input_vector.length_squared() > 1.0:
		return input_vector.normalized()
	return input_vector


func _event_pressed(event: InputEvent, keys: Array[int]) -> bool:
	if event is InputEventKey:
		var key_event := event as InputEventKey
		return key_event.pressed and not key_event.echo and (key_event.keycode in keys or key_event.physical_keycode in keys)
	return false


func _ensure_collision() -> void:
	var collision_shape := get_node_or_null("CollisionShape2D") as CollisionShape2D
	if collision_shape == null:
		collision_shape = CollisionShape2D.new()
		collision_shape.name = "CollisionShape2D"
		add_child(collision_shape)

	collision_shape.position = Vector2(0.0, -_visual_height * 0.18)
	var rectangle := collision_shape.shape as RectangleShape2D
	if rectangle == null:
		rectangle = RectangleShape2D.new()
		collision_shape.shape = rectangle
	rectangle.size = Vector2(_visual_height * 0.28, _visual_height * 0.36)


func _ensure_sprite() -> void:
	if _sprite != null:
		return

	_sprite = get_node_or_null("HeroAnimatedSprite") as AnimatedSprite2D
	if _sprite == null:
		_sprite = AnimatedSprite2D.new()
		_sprite.name = "HeroAnimatedSprite"
		add_child(_sprite)

	_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_sprite.sprite_frames = _build_sprite_frames()
	_sprite.animation = &"idle_south"
	_sprite.frame = 0
	_apply_sprite_scale()
	_update_animation(Vector2.ZERO)


func _build_sprite_frames() -> SpriteFrames:
	var idle_texture := _load_texture(IDLE_SPRITESHEET_PATH)
	var jog_texture := _load_texture(SPRITESHEET_PATH)
	var idle_frame_size := Vector2(
		idle_texture.get_width() / float(IDLE_FRAME_COLUMNS),
		idle_texture.get_height() / float(IDLE_FRAME_ROWS)
	)
	var jog_frame_size := Vector2(
		jog_texture.get_width() / float(FRAME_COLUMNS),
		jog_texture.get_height() / float(FRAME_ROWS)
	)
	var frames := SpriteFrames.new()

	for animation_name in frames.get_animation_names():
		frames.remove_animation(animation_name)

	for row in range(DIRECTION_NAMES.size()):
		var direction_name: String = DIRECTION_NAMES[row]
		_add_single_frame_animation(frames, idle_texture, idle_frame_size, StringName("idle_%s" % direction_name), row, 0)
		_add_row_animation(frames, jog_texture, jog_frame_size, StringName("jog_%s" % direction_name), row, JOG_START_COLUMN, JOG_FRAME_COUNT, JOG_FPS)
	return frames


func _add_single_frame_animation(
	frames: SpriteFrames,
	texture: Texture2D,
	frame_size: Vector2,
	animation_name: StringName,
	row: int,
	column: int
) -> void:
	frames.add_animation(animation_name)
	frames.set_animation_speed(animation_name, 1.0)
	frames.set_animation_loop(animation_name, false)
	frames.add_frame(animation_name, _atlas_frame(texture, frame_size, row, column))


func _add_row_animation(
	frames: SpriteFrames,
	texture: Texture2D,
	frame_size: Vector2,
	animation_name: StringName,
	row: int,
	start_column: int,
	frame_count: int,
	fps: float
) -> void:
	frames.add_animation(animation_name)
	frames.set_animation_speed(animation_name, fps)
	frames.set_animation_loop(animation_name, true)
	for offset in range(frame_count):
		frames.add_frame(animation_name, _atlas_frame(texture, frame_size, row, start_column + offset))


func _atlas_frame(texture: Texture2D, frame_size: Vector2, row: int, column: int) -> AtlasTexture:
	var atlas := AtlasTexture.new()
	atlas.atlas = texture
	atlas.region = Rect2(
		Vector2(frame_size.x * column, frame_size.y * row),
		frame_size
	)
	return atlas


func _load_texture(path: String) -> Texture2D:
	var texture := load(path) as Texture2D
	if texture == null:
		push_error("Failed to load texture: %s" % path)
		return ImageTexture.create_from_image(Image.create(16, 16, false, Image.FORMAT_RGBA8))
	return texture


func _apply_sprite_scale() -> void:
	if _sprite == null:
		return

	_apply_sprite_transform(String(_sprite.animation).begins_with("jog_"))


func _apply_sprite_transform(is_moving: bool) -> void:
	if _sprite == null:
		return

	var texture_size := _load_texture(SPRITESHEET_PATH).get_size()
	var frame_height := texture_size.y / float(FRAME_ROWS)
	var visual_scale: float = _visual_height / frame_height
	if is_moving:
		visual_scale *= JOG_TO_IDLE_VISUAL_SCALE
	_sprite.scale = Vector2.ONE * visual_scale
	_sprite.position = Vector2(0.0, -frame_height * visual_scale * 0.5)


func _update_animation(input_vector: Vector2) -> void:
	if _sprite == null:
		return

	var is_moving := input_vector.length_squared() > 0.0
	var animation_name := _animation_for_state(facing, is_moving)
	if _sprite.animation != animation_name:
		_sprite.animation = animation_name
		_sprite.frame = 0
	_apply_sprite_transform(is_moving)
	_sprite.flip_h = false

	if is_moving:
		if not _sprite.is_playing():
			_sprite.play()
	else:
		_sprite.stop()
		_sprite.frame = 0


func _animation_for_state(direction: Vector2, is_moving: bool) -> StringName:
	var prefix := "idle"
	if is_moving:
		prefix = "jog"
	return StringName("%s_%s" % [prefix, _direction_name_for_vector(direction)])


func _direction_name_for_vector(direction: Vector2) -> String:
	var horizontal := 0
	var vertical := 0
	if direction.x > 0.2:
		horizontal = 1
	elif direction.x < -0.2:
		horizontal = -1
	if direction.y > 0.2:
		vertical = 1
	elif direction.y < -0.2:
		vertical = -1

	if horizontal > 0 and vertical < 0:
		return "northeast"
	if horizontal < 0 and vertical < 0:
		return "northwest"
	if horizontal < 0 and vertical > 0:
		return "southwest"
	if horizontal > 0 and vertical > 0:
		return "southeast"
	if horizontal > 0:
		return "east"
	if horizontal < 0:
		return "west"
	if vertical < 0:
		return "north"
	return "south"


func _clamp_to_world_bounds() -> void:
	if _world_bounds.size.x <= 0.0 or _world_bounds.size.y <= 0.0:
		return

	position = Vector2(
		clamp(position.x, _world_bounds.position.x, _world_bounds.position.x + _world_bounds.size.x),
		clamp(position.y, _world_bounds.position.y, _world_bounds.position.y + _world_bounds.size.y)
	)
