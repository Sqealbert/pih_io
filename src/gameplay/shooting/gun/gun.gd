extends Node2D
class_name Gun

@export var bullet_scene: PackedScene

@export var data: GunData

@export var sprite: Sprite2D
@export var shoot_cooldown: Timer
@export var muzzle: Marker2D
@export var is_player: bool

@export_category("Audio")
@export var shoot_sound: AudioStreamPlayer

var target: Vector2

var bullet_speed: float
var damage: int
var fire_rate: float
var is_auto: bool

func setup():
	shoot_cooldown.wait_time = data.fire_rate
	bullet_speed = data.speed
	damage = data.damage
	sprite.texture = data.texture
	sprite.flip_h = data.texture_flip_h
	muzzle.position = data.muzzle_pos
	is_auto = data.is_auto
	shoot_sound.stream = data.gun_sound

func _process(_delta: float) -> void:
	look_at(target)
	rotation_degrees = fmod(rotation_degrees, 360.0)

func get_input():
	if Input.is_action_just_pressed("shoot") and !is_auto:
		shoot()
	elif Input.is_action_pressed("shoot") and is_auto:
		shoot()

func shoot():
	if !shoot_cooldown.time_left:
		shoot_sound.play()
		shoot_cooldown.start()
		var bullet = bullet_scene.instantiate()
		bullet.setup(muzzle.global_position,rotation_degrees,bullet_speed,damage,is_player)
		get_tree().current_scene.add_child(bullet)
