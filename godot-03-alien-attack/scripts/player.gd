extends CharacterBody2D

signal took_damage

@export var speed: float = 300.0
@export var rocket_container: Node

const ROCKET_SCENE: PackedScene = preload("res://scenes/rocket.tscn")

func _process(_delta):
	if Input.is_action_just_pressed("shoot"):
		shoot()	

func _physics_process(_delta):
	var direction := Input.get_vector("move_left","move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
	
	var screen_size = get_viewport_rect().size
	global_position = global_position.clamp(Vector2(0, 0), screen_size)
	
	
func shoot():	
	var rocket := ROCKET_SCENE.instantiate()	
	rocket_container.add_child(rocket)
	rocket.global_position = global_position + Vector2(80, 0)

func take_damage():
	emit_signal("took_damage")

func die():
	queue_free()
