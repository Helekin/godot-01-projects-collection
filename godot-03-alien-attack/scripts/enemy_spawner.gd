extends Node

signal enemy_spawned(enemy_instance)

const ENEMY_SCENE : PackedScene = preload("res://scenes/enemy.tscn")

@export var enemy_container:Node

@onready var spawn_points: Array[Node] = $SpawnPositions.get_children()

func _on_timer_timeout():
	spawn_enemy()

func spawn_enemy():
	var enemy = ENEMY_SCENE.instantiate()
	enemy_container.add_child(enemy)
	enemy.global_position = spawn_points.pick_random().global_position	
	emit_signal("enemy_spawned", enemy)
