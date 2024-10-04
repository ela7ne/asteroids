extends Area2D
class_name Asteroid

signal exploded(pos, size)

var move_vector := Vector2(0,-1)
var speed := 200
enum AsteroidSize{Larger, Large, Small}
@export var size := AsteroidSize.Large
@onready var sprite = $Sprite2D
@onready var collshape = $CollisionShape2D


func _ready():
	connect("area_entered", _area_entered)
	
	rotation = randf_range(0,2*PI)
	
	match size:
		AsteroidSize.Larger:
			speed = randf_range(20.0,100.0)
			sprite.texture = preload("res://PNG/Sprites/Meteors/spaceMeteors_001.png")
			collshape.set_deferred("shape", preload("res://resources/larger_asteroid.tres"))
		AsteroidSize.Large:
			speed = randf_range(50.0,100.0)
			sprite.texture = preload("res://PNG/Default/meteor_detailedLarge.png")
			collshape.set_deferred("shape", preload("res://resources/large_asteroid.tres"))
		AsteroidSize.Small:
			speed = randf_range(100.0,200.0)
			sprite.texture = preload("res://PNG/Default/meteor_detailedSmall.png")
			collshape.set_deferred("shape", preload("res://resources/small_asteroid.tres"))


func _physics_process(delta: float) -> void:
	global_position += move_vector.rotated((rotation)) * speed * delta

	var radius = collshape.shape.radius
	var screen_size = get_viewport_rect().size
	if (global_position.y+radius) <0:
		global_position.y = (screen_size.y+radius)
	elif (global_position.y-radius) > screen_size.y:
		global_position.y =-radius
	if (global_position.x+radius) < 0:
		global_position.x =(screen_size.x+radius)
	elif (global_position.x-radius) > screen_size.x:
		global_position.x = -radius

func explode():
	emit_signal("exploded", global_position, size)
	queue_free()

func _area_entered(area : Area2D) -> void:
	queue_free()
