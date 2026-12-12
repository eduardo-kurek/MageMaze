class_name Player
extends CharacterBody2D

@onready var health_component : HealthComponent = $HealthComponent

@export var max_health: IntStat

var _entry_max_health := 0

func _ready() -> void:
	health_component.died.connect(_on_died)
	max_health.stat_changed.connect(_on_max_health_changed)
	max_health.setup()
	
func _on_died() -> void:
	if _entry_max_health > 0:
		_restart_arena.call_deferred()
	else:
		get_tree().call_deferred("reload_current_scene")

func _restart_arena() -> void:
	var arena := load(get_tree().current_scene.scene_file_path) as PackedScene
	var error := enter_arena(arena, _entry_max_health, _entry_max_health)
	if error != OK:
		push_error("Falha ao reiniciar a arena: " + error_string(error))

func enter_arena(scene: PackedScene, maximum: int, current: int) -> Error:
	var arena := scene.instantiate()
	var next_player: Player = arena.get_node("Player")
	# Apply the checkpoint after the new health component and HUD initialize.
	arena.ready.connect(next_player.restore_health_stats.bind(maximum, current),
		CONNECT_DEFERRED | CONNECT_ONE_SHOT)
	var error := get_tree().change_scene_to_node(arena)
	if error != OK:
		arena.queue_free()
	return error
	
func _on_max_health_changed(old_value: int, new_value: int) -> void:
	health_component.set_max_health(new_value)

func restore_health_stats(maximum: int, current: int) -> void:
	_entry_max_health = maximum
	max_health.increase(maximum - max_health.value)
	health_component.restore_health(current)
