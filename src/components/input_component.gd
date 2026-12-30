extends Node
class_name InputComponent

var entity: CharacterBody2D

var direction: Vector2 = Vector2.ZERO

var context: CharcterContext

func setup(p_context: CharcterContext):
	context = p_context
	entity = context.charcter
	context.input = self

func get_direction() -> void:
	pass
