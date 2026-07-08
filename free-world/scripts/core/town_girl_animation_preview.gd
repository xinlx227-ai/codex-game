extends Node2D

const BACKGROUND_IMAGE_PATH := "res://assets/maps/forest/opening_forest.png"
const TOWN_GIRL_SHEET_PATH := "res://assets/sprites/characters/town_girl/town_girl_walk_4dir_5frame.png"
const PREVIEW_MAX_WINDOW_SIZE := Vector2i(1280, 1280)
const FRAME_COLUMNS := 5
const FRAME_ROWS := 4
const WALK_FPS := 7.5
const TOWN_GIRL_VISUAL_HEIGHT := 142.0
const DIRECTIONS := [
	{"name": "down", "row": 0, "position": Vector2(520.0, 835.0), "velocity": Vector2.DOWN},
	{"name": "up", "row": 1, "position": Vector2(650.0, 705.0), "velocity": Vector2.UP},
	{"name": "left", "row": 2, "position": Vector2(790.0, 835.0), "velocity": Vector2.LEFT},
	{"name": "right", "row": 3, "position": Vector2(650.0, 960.0), "velocity": Vector2.RIGHT},
]

var world: Node2D
var background: Sprite2D
var background_size: Vector2 = Vector2.ONE
var _walker: AnimatedSprite2D
var _walker_path: Array[Vector2] = [
	Vector2(625.0, 1040.0),
	Vector2(625.0, 780.0),
	Vector2(790.0, 780.0),
	Vector2(790.0, 1040.0),
]
var _walker_target_index: int = 1


func _ready() -> void:
	_resolve_scene_nodes()
	_configure_background()
	_build_preview_sprites()
	_fit_window_to_background()
	get_viewport().size_changed.connect(_fit_world_to_viewport)
	call_deferred("_fit_world_to_viewport")


func _process(delta: float) -> void:
	if _walker == null:
		return

	var target: Vector2 = _walker_path[_walker_target_index]
	var to_target: Vector2 = target - _walker.position
	if to_target.length() <= 2.0:
		_walker.position = target
		_walker_target_index = (_walker_target_index + 1) % _walker_path.size()
		to_target = _walker_path[_walker_target_index] - _walker.position

	var direction: Vector2 = to_target.normalized()
	_walker.position += direction * 78.0 * delta
	_walker.animation = _animation_for_direction(direction)
	if not _walker.is_playing():
		_walker.play()


func _resolve_scene_nodes() -> void:
	world = get_node("SingleScreenWorld") as Node2D
	background = world.get_node("OpeningForestFullBackground") as Sprite2D


func _configure_background() -> void:
	if background.texture == null:
		background.texture = _load_texture(BACKGROUND_IMAGE_PATH)
	background.centered = false
	background.z_index = -100
	background_size = background.texture.get_size()


func _build_preview_sprites() -> void:
	var sprite_frames := _build_town_girl_sprite_frames()
	for direction_data in DIRECTIONS:
		var sprite := _create_town_girl_sprite(sprite_frames)
		sprite.name = "TownGirlWalk%s" % String(direction_data["name"]).capitalize()
		sprite.position = direction_data["position"]
		sprite.animation = StringName("walk_%s" % direction_data["name"])
		sprite.play()
		world.add_child(sprite)

	_walker = _create_town_girl_sprite(sprite_frames)
	_walker.name = "TownGirlMovingPreview"
	_walker.position = _walker_path[0]
	_walker.animation = &"walk_up"
	_walker.play()
	world.add_child(_walker)


func _create_town_girl_sprite(sprite_frames: SpriteFrames) -> AnimatedSprite2D:
	var sprite := AnimatedSprite2D.new()
	sprite.sprite_frames = sprite_frames
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sprite.centered = true
	sprite.offset = Vector2(0.0, -_town_girl_frame_height() * 0.5)
	sprite.z_as_relative = false
	sprite.y_sort_enabled = true
	sprite.scale = Vector2.ONE * _town_girl_scale()
	return sprite


func _build_town_girl_sprite_frames() -> SpriteFrames:
	var texture := _load_texture(TOWN_GIRL_SHEET_PATH)
	var frame_size := Vector2(
		texture.get_width() / float(FRAME_COLUMNS),
		texture.get_height() / float(FRAME_ROWS)
	)
	var frames := SpriteFrames.new()
	for animation_name in frames.get_animation_names():
		frames.remove_animation(animation_name)

	for direction_data in DIRECTIONS:
		var animation_name := StringName("walk_%s" % direction_data["name"])
		frames.add_animation(animation_name)
		frames.set_animation_speed(animation_name, WALK_FPS)
		frames.set_animation_loop(animation_name, true)
		for column in range(FRAME_COLUMNS):
			frames.add_frame(animation_name, _atlas_frame(texture, frame_size, int(direction_data["row"]), column))
	return frames


func _atlas_frame(texture: Texture2D, frame_size: Vector2, row: int, column: int) -> AtlasTexture:
	var atlas := AtlasTexture.new()
	atlas.atlas = texture
	atlas.region = Rect2(
		Vector2(frame_size.x * column, frame_size.y * row),
		frame_size
	)
	return atlas


func _animation_for_direction(direction: Vector2) -> StringName:
	if abs(direction.x) > abs(direction.y):
		if direction.x < 0.0:
			return &"walk_left"
		return &"walk_right"
	if direction.y < 0.0:
		return &"walk_up"
	return &"walk_down"


func _town_girl_scale() -> float:
	return TOWN_GIRL_VISUAL_HEIGHT / _town_girl_frame_height()


func _town_girl_frame_height() -> float:
	var texture := _load_texture(TOWN_GIRL_SHEET_PATH)
	return texture.get_height() / float(FRAME_ROWS)


func _fit_window_to_background() -> void:
	if background_size.x <= 0.0 or background_size.y <= 0.0:
		return

	var scale: float = min(
		float(PREVIEW_MAX_WINDOW_SIZE.x) / background_size.x,
		float(PREVIEW_MAX_WINDOW_SIZE.y) / background_size.y
	)
	var window_size := Vector2i(
		roundi(background_size.x * scale),
		roundi(background_size.y * scale)
	)
	DisplayServer.window_set_size(window_size)
	DisplayServer.window_set_min_size(Vector2i(480, 480))


func _fit_world_to_viewport() -> void:
	if world == null or background_size.x <= 0.0 or background_size.y <= 0.0:
		return

	var viewport_size := Vector2(get_viewport_rect().size)
	var fit_scale: float = min(
		viewport_size.x / background_size.x,
		viewport_size.y / background_size.y
	)
	world.scale = Vector2.ONE * fit_scale
	world.position = (viewport_size - background_size * fit_scale) * 0.5


func _load_texture(path: String) -> Texture2D:
	var texture := load(path) as Texture2D
	if texture == null:
		push_error("Failed to load texture: %s" % path)
		return ImageTexture.create_from_image(Image.create(16, 16, false, Image.FORMAT_RGBA8))
	return texture
