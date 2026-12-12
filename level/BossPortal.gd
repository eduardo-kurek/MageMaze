extends Area2D

@export var destination: PackedScene

var entering := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is Player and not entering:
		entering = true
		_enter_boss_room.call_deferred(body)

func _enter_boss_room(player: Player) -> void:
	if not is_instance_valid(player) or player.health_component.current_health <= 0:
		entering = false
		return

	var error := player.enter_arena(destination, int(player.max_health.value),
		player.health_component.current_health)
	if error != OK:
		entering = false
		push_error("Falha ao entrar na arena: " + error_string(error))
