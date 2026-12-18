extends Area2D

signal died

@export var speed: float = 500.0

func _physics_process(delta: float) -> void:
	global_position.x -= speed * delta

func die() -> void:
	died.emit()
	queue_free()

func _on_body_entered(body: Node2D) -> void:
	if(body.has_method("take_damage")):
		body.take_damage()
	die()
