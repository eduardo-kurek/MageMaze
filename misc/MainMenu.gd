extends CenterContainer

@export var open_on_credits := false

func _ready() -> void:
	if open_on_credits:
		_show_page($Credits)
	else:
		_show_page($Home)

func _show_page(page: VBoxContainer) -> void:
	for child in get_children():
		child.visible = child == page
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
