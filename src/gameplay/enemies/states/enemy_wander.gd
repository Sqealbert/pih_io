extends State
class_name EnemyWander

var context: CharcterContext

@export var wander_timer: Timer

func enter():
	wander_timer.timeout.connect(_on_wander_timer_timeout)

func physics_update(_delta: float):
	context.movement.move(context.input.direction)
	context.movement.update_entity_movement()

func _on_wander_timer_timeout():
	context.input.direction = context.input.get_random_direction()
