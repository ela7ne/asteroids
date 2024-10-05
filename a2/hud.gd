class_name UI extends Control

@onready var lives = $Lives
var life_scene = preload("res://life.tscn")

func init_lives(amount):
	for ul in lives.get_children():
		ul.queue_free()
	for i in amount:
		var ul = life_scene.instantiate()
		lives.add_child(ul)
