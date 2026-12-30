extends CharacterBody2D
class_name BaseEnemy

@export var component_container: Node
@export var state_machine: StateMachine

var context: CharcterContext = CharcterContext.new()

func _ready() -> void:
	context.charcter = self
	for child in component_container.get_children():
		if child.has_method("setup"):
			child.setup(context)
	state_machine.init(context)
