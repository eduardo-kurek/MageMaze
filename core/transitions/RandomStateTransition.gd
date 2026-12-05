class_name RandomStateTransition
extends StateTransition

@export var target_states: Array[StringName] = []

func resolve_state() -> StringName:
	if target_states.is_empty():
		push_error("RandomStateTransition não possui estados de destino")
		return &""
	return target_states.pick_random()

func validate(valid_state_ids: Dictionary, source_state_id: StringName) -> bool:
	var is_valid := true
	if condition == null:
		push_error("Estado '%s' contém transição sem condição" % source_state_id)
		is_valid = false

	if target_states.is_empty():
		push_error("Estado '%s' contém transição aleatória sem destinos" % source_state_id)
		return false

	for target_state in target_states:
		if not valid_state_ids.has(target_state):
			push_error("Estado '%s' aponta para '%s', que não existe" % [source_state_id, target_state])
			is_valid = false

	return is_valid
