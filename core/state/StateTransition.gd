class_name StateTransition
extends Resource

@export var condition: StateCondition

func resolve_state(_ctx: StateContext = null) -> StringName:
	push_error("StateTransition.resolve_state() não implementado")
	return &""

func validate(valid_state_ids: Dictionary, source_state_id: StringName) -> bool:
	var is_valid := true
	if condition == null:
		push_error("Estado '%s' contém transição sem condição" % source_state_id)
		is_valid = false

	var target_state := resolve_state()
	if not valid_state_ids.has(target_state):
		push_error("Estado '%s' aponta para '%s', que não existe" % [source_state_id, target_state])
		is_valid = false

	return is_valid
