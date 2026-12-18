extends Node

var lives: int = 3
var score: int = 0
var game_over: bool = false

@onready var player: CharacterBody2D = $Player
@onready var hud = $UI/HUD

func _ready() -> void:
	hud.set_score_label(score)

func _on_deathzone_area_entered(area: Area2D) -> void:
	area.queue_free()

func _on_player_took_damage() -> void:
	if game_over:
		return
	lives -= 1
	if (lives <= 0):
		game_over = true
		player.die()

func _on_enemy_spawner_enemy_spawned(enemy_instance:Area2D) -> void:
	enemy_instance.died.connect(_on_enemy_died)

func _on_enemy_died() -> void:
	score += 100
	hud.set_score_label(score)
