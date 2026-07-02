class_name PrototypeHUD
extends CanvasLayer

signal dialogue_finished

var _health_label: Label
var _objective_label: Label
var _weapon_label: Label
var _prompt_label: Label
var _notice_label: Label
var _dialogue_panel: PanelContainer
var _dialogue_text: Label

var _dialogue_lines: Array[String] = []
var _dialogue_index: int = -1
var _notice_timer: float = 0.0


func _ready() -> void:
	_create_labels()
	_create_dialogue_panel()
	hide_prompt()
	set_process(true)


func _process(delta: float) -> void:
	if _notice_timer > 0.0:
		_notice_timer -= delta
		if _notice_timer <= 0.0:
			_notice_label.visible = false


func set_health(current: int, maximum: int) -> void:
	_health_label.text = "HP: %d/%d" % [current, maximum]


func set_objective(text: String) -> void:
	_objective_label.text = text


func set_weapon(text: String) -> void:
	_weapon_label.text = "Weapon: " + text


func set_opening_mode(enabled: bool) -> void:
	_health_label.visible = not enabled
	_weapon_label.visible = not enabled
	_notice_label.visible = false
	hide_prompt()


func show_prompt(text: String) -> void:
	_prompt_label.text = text
	_prompt_label.visible = true


func hide_prompt() -> void:
	if _prompt_label != null:
		_prompt_label.visible = false


func show_notice(text: String, seconds: float = 1.5) -> void:
	_notice_label.text = text
	_notice_label.visible = true
	_notice_timer = seconds


func show_dialogue(lines: PackedStringArray) -> void:
	_dialogue_lines.clear()
	for line in lines:
		_dialogue_lines.append(line)

	if _dialogue_lines.is_empty():
		return

	_dialogue_index = 0
	_dialogue_panel.visible = true
	hide_prompt()
	_update_dialogue_text()


func advance_dialogue() -> void:
	if not is_dialogue_active():
		return

	_dialogue_index += 1
	if _dialogue_index >= _dialogue_lines.size():
		_dialogue_index = -1
		_dialogue_panel.visible = false
		dialogue_finished.emit()
		return

	_update_dialogue_text()


func is_dialogue_active() -> bool:
	return _dialogue_panel != null and _dialogue_panel.visible


func _update_dialogue_text() -> void:
	var suffix := "\n\nEnter"
	_dialogue_text.text = _dialogue_lines[_dialogue_index] + suffix


func _create_labels() -> void:
	_health_label = Label.new()
	_health_label.position = Vector2(12.0, 8.0)
	_health_label.size = Vector2(180.0, 24.0)
	add_child(_health_label)

	_weapon_label = Label.new()
	_weapon_label.position = Vector2(12.0, 32.0)
	_weapon_label.size = Vector2(220.0, 24.0)
	add_child(_weapon_label)

	_objective_label = Label.new()
	_objective_label.position = Vector2(190.0, 8.0)
	_objective_label.size = Vector2(430.0, 42.0)
	_objective_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	add_child(_objective_label)

	_prompt_label = Label.new()
	_prompt_label.position = Vector2(424.0, 214.0)
	_prompt_label.size = Vector2(190.0, 28.0)
	_prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	add_child(_prompt_label)

	_notice_label = Label.new()
	_notice_label.position = Vector2(180.0, 58.0)
	_notice_label.size = Vector2(300.0, 36.0)
	_notice_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_notice_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_notice_label.visible = false
	add_child(_notice_label)


func _create_dialogue_panel() -> void:
	_dialogue_panel = PanelContainer.new()
	_dialogue_panel.position = Vector2(42.0, 250.0)
	_dialogue_panel.size = Vector2(556.0, 88.0)
	_dialogue_panel.visible = false
	add_child(_dialogue_panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 12)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_top", 9)
	margin.add_theme_constant_override("margin_bottom", 9)
	_dialogue_panel.add_child(margin)

	_dialogue_text = Label.new()
	_dialogue_text.size = Vector2(532.0, 70.0)
	_dialogue_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	margin.add_child(_dialogue_text)
