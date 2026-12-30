extends Node

func _ready() -> void:
	$Systems/LevelManager.load_level($Systems/LevelManager.current_level_index)
