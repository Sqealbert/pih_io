extends Node2D
class_name MouseTargetComponent

var context: CharcterContext

func setup(p_context: CharcterContext):
	context = p_context

func _process(_delta: float) -> void:
	context.gun.target = get_global_mouse_position()
