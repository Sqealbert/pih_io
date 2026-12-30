extends Area2D
class_name BaseBullet

var speed: float

func _physics_process(delta: float) -> void:
	position += transform.x * speed * delta
