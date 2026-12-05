class_name SingleStateTransition
extends StateTransition

@export var target_state: StringName

func resolve_state(_ctx: StateContext = null) -> StringName:
	return target_state
