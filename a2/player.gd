extends CharacterBody2D
class_name Player

signal died

@export var speed := 300
@export var rotation_speed = 3
@export var laser_cd := 15
@export var recoil_force := 20

var laser_cd_left := 1
var rotation_dir = 0
var alive := true

const bulletPacked : PackedScene = preload("res://laser.tscn")


@onready var screen_size = get_viewport_rect().size
@onready var sprite = $PlayerSprite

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
		$LaserSound.play()
	
func die():
	if alive == true:
		alive = false
		emit_signal("died")
		sprite.visible = false
		process_mode = Node.PROCESS_MODE_DISABLED
		
func respawn(pos):
	if alive == false:
		alive = true
		global_position = pos
		velocity = Vector2.ZERO
		sprite.visible = true
		process_mode = Node.PROCESS_MODE_INHERIT
		

func screen_wrap():
	position.x = wrapf(position.x, 0, screen_size.x)
	position.y = wrapf(position.y, 0, screen_size.y)
