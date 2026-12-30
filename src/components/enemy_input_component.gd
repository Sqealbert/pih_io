extends InputComponent
class_name EnemyInputComponent

func get_random_direction() -> Vector2:
	return Vector2(randi_range(-1,1),randi_range(-1,1))
