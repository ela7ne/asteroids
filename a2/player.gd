extends CharacterBody2D
class_name Player

@export var speed := 300
@export var rotation_speed = 3
var rotation_dir = 0

@onready var screen_size = get_viewport_rect().size

func get_input():
	rotation_dir = Input.get_axis("left", "right")
	velocity = transform.x * Input.get_axis("down", "up") * speed

func _physics_process(delta):
	get_input()
	move_and_slide()
	rotation += rotation_dir * rotation_speed * delta
	screen_wrap()
	
func screen_wrap():
	position.x = wrapf(position.x, 0, screen_size.x)
	position.y = wrapf(position.y, 0, screen_size.y)
