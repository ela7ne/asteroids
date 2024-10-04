extends CharacterBody2D
class_name Player

@export var speed := 300
@export var rotation_speed = 3
@export var laser_cd := 15
@export var recoil_force := 20
var laser_cd_left := 1
const bulletPacked : PackedScene = preload("res://laser.tscn")
var rotation_dir = 0
@onready var screen_size = get_viewport_rect().size

func get_input():
	rotation_dir = Input.get_axis("left", "right")
	#velocity = transform.x * Input.get_axis("down", "up") * speed

func _physics_process(delta):
	get_input()
	move_and_slide()
	rotation += rotation_dir * rotation_speed * delta
	screen_wrap()
	
	
func fire_bullet():
	var bullet : Node = bulletPacked.instantiate()
	add_sibling(bullet)
	bullet.global_position = global_position
	bullet.global_rotation = global_rotation
	

func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_SPACE) and laser_cd_left <= 0:
		fire_bullet()
		
		laser_cd_left = laser_cd
		velocity -= transform.x.normalized() * recoil_force
		
	if laser_cd_left > 0:
		laser_cd_left -= delta
	
	if Input.is_key_pressed(KEY_SPACE):
		$AudioStreamPlayer2D.play()

func screen_wrap():
	position.x = wrapf(position.x, 0, screen_size.x)
	position.y = wrapf(position.y, 0, screen_size.y)
