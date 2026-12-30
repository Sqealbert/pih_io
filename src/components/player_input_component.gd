extends InputComponent
class_name PlayerInputComponent

func get_direction() -> void:
	direction = Input.get_vector("move_left","move_right","move_up","move_down")
