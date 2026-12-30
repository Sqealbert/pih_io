extends State
class_name ChasePlayer

var context: CharcterContext

func physics_update(_delta: float):
	if context.detection.target != null:
		
