extends Node2D
class_name Player

@export var speed := 100
@export var rotation_speed = 1.5
var velocity = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("ui_left"):
		rotation -= rotation_speed * delta
	if Input.is_action_just_pressed("ui_right"):
		rotation += rotation_speed * delta
		
	if Input.is_action_just_pressed("ui_up"):
		velocity = Vector2(speed * delta, 0).rotated(rotation)
	else:
		velocity = Vector2.ZERO
		
	position += velocity

func _physics_process(delta):
	pass 
