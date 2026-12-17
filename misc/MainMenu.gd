extends CenterContainer

@export var open_on_credits := false

var _home_focus: Button

func _ready() -> void:
	if open_on_credits:
		_show_page($Credits)
	else:
		_show_page($Home)

func _unhandled_input(event: InputEvent) -> void:
	if not $Home.visible and event.is_action_pressed(&"ui_cancel"):
		get_viewport().set_input_as_handled()
		_open_home()

func _show_page(page: VBoxContainer) -> void:
	if $Home.visible and page != $Home:
		_home_focus = get_viewport().gui_get_focus_owner() as Button
	for child in get_children():
		child.visible = child == page
	if page == $Home and _home_focus != null:
		_home_focus.grab_focus()
		return
	for control in page.get_children():
		if control is Button:
			control.grab_focus()
			break

func _start_game() -> void:
	get_tree().change_scene_to_file("res://world.tscn")

func _open_home() -> void:
	_show_page($Home)

func _open_instructions() -> void:
	_show_page($Instructions)

func _open_controls() -> void:
	_show_page($Controls)

func _open_credits() -> void:
	_show_page($Credits)

func _open_boss_challenge() -> void:
	_show_page($BossChallenge)

func _start_boss_challenge() -> void:
	get_tree().change_scene_to_file("res://world_boss.tscn")
