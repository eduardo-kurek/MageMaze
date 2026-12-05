class_name CircleDirection
extends DirectionSource

@export var radius: float = 150.0
@export var clockwise: bool = true
@export var correction_gain: float = 2.0
@export var reference: String = ""

var center: Vector2 = Vector2.ZERO
var _center_initialized := false

func get_direction(actor: Node2D, _delta: float) -> Vector2:
	if not reference.is_empty():
		var reference_node := actor.get_node_or_null(NodePath(reference))
		if not reference_node is Marker2D:
			push_error("CircleDirection: referência '%s' não foi encontrada ou não é Marker2D" % reference)
			return Vector2.ZERO
		center = (reference_node as Marker2D).global_position
	else:
		if not _center_initialized:
			center = actor.global_position
			_center_initialized = true

	if radius <= 0.0:
		return Vector2.ZERO

	var offset := actor.global_position - center
	var dist := offset.length()
	if dist < 0.001:
		return Vector2.RIGHT

	var radial := offset / dist
	var tangent := -radial.orthogonal() if clockwise else radial.orthogonal()
	
	var error := clampf((radius - dist) / radius, -1.0, 1.0)

	return (tangent + radial * error * correction_gain).normalized()
