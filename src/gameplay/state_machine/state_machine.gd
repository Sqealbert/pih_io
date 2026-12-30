extends Node
class_name StateMachine

var current_state: State
var states: Dictionary = {}

var context: CharcterContext

@export var initial_state: State

func init(p_context: CharcterContext) -> void:
	context = p_context
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.context = context
			child.change_state.connect(on_child_change_state)
	
	if initial_state:
		current_state = initial_state
		initial_state.enter()

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func on_child_change_state(state: State,new_state_name: String) -> void:
	if state != current_state: return
	var new_state: State = states.get(new_state_name.to_lower())
	if !new_state: return
	
	if current_state: current_state.exit()
	
	new_state.enter()
	
	current_state = new_state
