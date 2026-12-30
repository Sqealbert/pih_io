extends Resource
class_name GunData

@export var texture: Texture2D
@export var muzzle_pos: Vector2
@export var gun_sound: AudioStream

@export var texture_flip_h: bool

@export var fire_rate: float = 0.1
@export var speed: float
@export var damage: int
@export var is_auto: bool
