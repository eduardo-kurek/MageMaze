class_name InputVectorDirection
extends DirectionSource

@export var left_action: StringName
@export var right_action: StringName
@export var up_action: StringName
@export var down_action: StringName
@export var screen_relative := false
@export var normalize_output := false

func get_direction(actor: Node2D, _delta: float) -> Vector2:
	var direction := Input.get_vector(left_action, right_action, up_action, down_action)
	if screen_relative:
		var screen_to_world := actor.get_canvas_transform().affine_inverse()
		direction = screen_to_world.basis_xform(direction)
	return direction.normalized() if normalize_output else direction
