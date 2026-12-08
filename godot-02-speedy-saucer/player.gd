extends RigidBody2D

@export var force: float = 1500.0
@export var move_damp: float = 3.0
@export var brake_damp: float = 8.0

func _physics_process(_delta):
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction != Vector2.ZERO:
		linear_damp = move_damp
		apply_central_force(direction * force)
	else:
		linear_damp = brake_damp
