class_name HealthInvincibilityAction
extends StateAction

@export var invincible := false

var _health: HealthComponent
var _previous_invincible := false

func enter(ctx: StateContext) -> void:
	_health = NodeFinder.find_child_of_type(ctx.actor, HealthComponent) as HealthComponent
	if _health == null:
		push_error("HealthInvincibilityAction: o ator '%s' não tem um HealthComponent" % ctx.actor.name)
		return

	_previous_invincible = _health.invincible
	_health.invincible = invincible

func exit(_ctx: StateContext) -> void:
	if _health:
		_health.invincible = _previous_invincible
		_health = null
