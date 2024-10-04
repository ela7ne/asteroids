extends Node2D

var asteroid_scene = preload("res://asteroid.tscn")
@onready var asteroids = $Asteroids
@onready var player = $Player
@onready var lasers = $Lasers

# Called when the node enters the scene tree for the first time.
func _ready():
	asteroids = $Asteroids
	asteroids.connect("exploded", asteroid_explode)

func play_laser_shot(laser):
	
	lasers.add_child(laser)


func asteroid_explode(pos, size):
	for i in range(2):
		match size:
			Asteroid.AsteroidSize.Larger:
				spawn_asteroid(pos, Asteroid.AsteroidSize.Large)
			Asteroid.AsteroidSize.Large:
				spawn_asteroid(pos, Asteroid.AsteroidSize.Small)
			Asteroid.AsteroidSize.Small:
				pass

func spawn_asteroid(pos, size):
	var a = asteroid_scene.instantiate()
	a.global_position = pos
	a.size = size
	a.connect("exploded", asteroid_explode)
	asteroids.call_deffered("add_child", a)
	
