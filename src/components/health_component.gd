extends Node
class_name HealthComponent

@export var max_health: int

var context: CharcterContext

func setup(p_context: CharcterContext):
	context = p_context
