extends Node
class_name MovementComponent

@export var speed: int

var entity: CharacterBody2D
var context: CharcterContext

func setup(p_context: CharcterContext):
	context = p_context
	entity = context.charcter
	context.movement = self

func move(direction: Vector2) -> void:
	entity.velocity = direction * speed

func move_toward_target(target: Node):
	context.charcter.velocity.x = move_toward(context.charcter.velocity.x,speed,del)

func update_entity_movement() -> void:
	entity.move_and_slide()
