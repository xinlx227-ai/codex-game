extends Node2D

const BACKGROUND_IMAGE_PATH := "res://assets/maps/forest/opening_forest.png"
const PREVIEW_MAX_WINDOW_SIZE := Vector2i(1280, 1280)
const PLAYER_START_POSITION := Vector2(580.0, 790.0)
const PLAYER_VISUAL_HEIGHT := 150.0

var world: Node2D
var background: Sprite2D
var player: PlayerController
var background_size: Vector2 = Vector2.ONE


func _ready() -> void:
	_resolve_scene_nodes()
	_configure_scene_nodes()
	_fit_window_to_background()
	get_viewport().size_changed.connect(_fit_world_to_viewport)
	call_deferred("_fit_world_to_viewport")


func _resolve_scene_nodes() -> void:
	world = get_node("SingleScreenWorld") as Node2D
	background = world.get_node("OpeningForestFullBackground") as Sprite2D
	player = world.get_node("Player") as PlayerController


func _configure_scene_nodes() -> void:
	if background.texture == null:
		background.texture = _load_texture(BACKGROUND_IMAGE_PATH)
	background.centered = false
	background.z_index = -100
	background_size = background.texture.get_size()

	player.attack_enabled = false
	player.position = PLAYER_START_POSITION
	player.set_world_bounds(Rect2(Vector2.ZERO, background_size))
	player.set_visual_height(PLAYER_VISUAL_HEIGHT)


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
