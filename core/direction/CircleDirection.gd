class_name CircleDirection
extends DirectionSource

@export var radius: float = 150.0
@export var clockwise: bool = true
@export var correction_gain: float = 2.0

var center: Vector2 = Vector2.ZERO

func get_direction(actor: Node2D, _delta: float) -> Vector2:
	if center == Vector2.ZERO:
		center = actor.global_position

	var offset := actor.global_position - center
	var dist := offset.length()
	if dist < 0.001:
		return Vector2.RIGHT

	var radial := offset / dist
	var tangent := -radial.orthogonal() if clockwise else radial.orthogonal()
	
	var error := clampf((radius - dist) / radius, -1.0, 1.0)

	return (tangent + radial * error * correction_gain).normalized()
