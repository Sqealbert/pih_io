extends Area2D
class_name DetectionComponent

var context: CharcterContext
var target: Player

func setup(p_context: CharcterContext):
	context = p_context
	context.detection = self
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Player):
	if body.is_in_group("player"):
		target = body

func _on_body_exited(body: Player):
	if body.is_in_group("player"):
		target = null
