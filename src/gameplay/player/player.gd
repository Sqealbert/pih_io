extends CharacterBody2D
class_name Player

@export var state_machine: StateMachine

@export var component_container: Node

@export var gun: Gun

var context: CharcterContext = CharcterContext.new()

func _ready() -> void:
	context.charcter = self
	context.gun = gun
	context.gun.setup()
	for child in component_container.get_children():
		if child.has_method("setup"):
			child.setup(context)
	state_machine.init(context)
