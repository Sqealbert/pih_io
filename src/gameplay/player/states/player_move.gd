extends State

@export var player: Player

var context: CharcterContext

func physics_update(_delta: float):
	context.input.get_direction()
	context.movement.move(context.input.direction)
	context.movement.update_entity_movement()
