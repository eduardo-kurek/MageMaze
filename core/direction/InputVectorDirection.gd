class_name InputVectorDirection
extends DirectionSource

@export var left_action: StringName
@export var right_action: StringName
@export var up_action: StringName
@export var down_action: StringName

func get_direction(_actor: Node, _delta: float) -> Vector2:
	return Input.get_vector(left_action, right_action, up_action, down_action)
