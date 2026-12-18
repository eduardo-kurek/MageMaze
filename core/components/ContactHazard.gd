class_name ContactHazard
extends DamageSource

@export_range(0.1, 1.0, 0.05) var slow_multiplier: float = 0.45
@export_range(0.1, 10.0, 0.1) var slow_duration: float = 1.5
@export_range(0.1, 10.0, 0.1) var tick_interval: float = 0.8

var _overlapping_targets: Dictionary = {}

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _on_area_entered(area: Area2D) -> void:
	var target := area.get_parent()
	if target == null:
		return
	_apply_slow(target)
	_overlapping_targets[area] = tick_interval

func _on_area_exited(area: Area2D) -> void:
	_overlapping_targets.erase(area)

func _physics_process(delta: float) -> void:
	for area: Area2D in _overlapping_targets.keys():
		if not is_instance_valid(area):
			_overlapping_targets.erase(area)
			continue
		var remaining: float = _overlapping_targets[area] - delta
		if remaining <= 0.0:
			remaining = tick_interval
			var target := area.get_parent()
			if target != null:
				_apply_slow(target)
				var health := NodeFinder.find_child_of_type(target, HealthComponent) as HealthComponent
				if health != null:
					health.take_damage(damage)
		_overlapping_targets[area] = remaining

func _apply_slow(target: Node) -> void:
	var move_controller := NodeFinder.find_child_of_type(target, MoveController) as MoveController
	if move_controller != null:
		move_controller.apply_slow(slow_multiplier, slow_duration)
