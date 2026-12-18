class_name WeaponAction
extends StateAction

@export var weapons: Array[Weapon] = []
@export var single_shot: bool = false

func enter(ctx: StateContext) -> void:
	if not single_shot:
		return
	var actor := ctx.actor as Node2D
	for weapon in weapons:
		weapon.fire(actor, ctx.delta)

func update_physics(ctx: StateContext) -> void:
	if single_shot:
		return
	var actor := ctx.actor as Node2D
	for weapon in weapons:
		weapon.tick(ctx.delta, actor)
