extends Node

@export var level_container: Node2D = null 
@export var levels: Array[LevelData] = []

@onready var max_level := levels.size()

var current_level_index: int = 0
var unlocked_level_index: int = 0

func load_level(index: int) -> void:
	if index < 0 or index >= levels.size() or level_container == null:
		push_warning("Invalid level index or missing LevelContainer!")
		return
		
	current_level_index = index
	
	for child in level_container.get_children():
		child.queue_free()
		
	var level_scene: PackedScene = load(levels[index].scene_path)
	var new_level: Node = level_scene.instantiate()
	level_container.add_child(new_level)

func reload_level() -> void:
	load_level(current_level_index)

func _process(_delta: float) -> void:
	debug_input()

func debug_input():
	if Input.is_action_just_pressed("debug_next_level"):
		current_level_index += 1
		load_level(current_level_index)
	if Input.is_action_just_pressed("debug_previous_level"):
		current_level_index -= 1
		load_level(current_level_index)
	if Input.is_action_just_pressed("debug_reload_level"):
		reload_level()
