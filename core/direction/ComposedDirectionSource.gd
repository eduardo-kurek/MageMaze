class_name ComposedDirectionSource
extends DirectionSource

@export var sources: Array[DirectionSource] = []

func get_direction(actor: Node2D, delta: float) -> Vector2:
	for source in sources:
		if source == null:
			continue
		var direction := source.get_direction(actor, delta)
		if direction != Vector2.ZERO:
			return direction
	return Vector2.ZERO
