extends Node2D

var asteroid_scene = preload("res://asteroid.tscn")
@onready var asteroids = $Asteroids
@onready var player = $Player
@onready var lasers = $Lasers
@onready var player_spawn_pos = $PlayerSpawnPos
@onready var hud = $UI/HUD

var lives = 3:
	set(value):
		lives = value
		hud.init_lives(lives)

# Called when the node enters the scene tree for the first time.
func _ready():
	var lives = 3
	player.connect("died", _on_player_died)
	asteroids = $Asteroids


func asteroid_explode(pos, size):
	$AsteroidExplode.play()
	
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

func _on_player_died():
	$Death.play()
	lives -= 1
	player.global_position = player_spawn_pos.global_position
	if lives <= 0:
		await get_tree().create_timer(1).timeout
		get_tree().reload_current_scene()
	else:
		await get_tree().create_timer(2).timeout
		player.respawn(player_spawn_pos.global_position)

	
