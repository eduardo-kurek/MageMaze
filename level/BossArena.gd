extends Node2D

const MENU := preload("res://misc/MainMenu.tscn")

func _ready() -> void:
	$Boss/HealthComponent.died.connect(_show_credits, CONNECT_ONE_SHOT | CONNECT_DEFERRED)

func _show_credits() -> void:
	if not is_inside_tree():
		return
	var menu := MENU.instantiate()
	menu.open_on_credits = true
	get_tree().change_scene_to_node(menu)
