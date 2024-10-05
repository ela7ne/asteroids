extends Area2D
class_name Laser

@export var speed := 300 
var move_vector := Vector2(0,-1)
var lifetime = 1
var collision_shape := CollisionShape2D


func _physics_process(delta):
	global_position += move_vector.rotated(rotation) * speed * delta
	lifetime -= delta
	
	if lifetime <=0:
		queue_free()


func _on_area_entered(area):
	if area is Asteroid:
		var asteroid = area
		asteroid.explode()
		$AsteroidExplode.play()
		queue_free()
