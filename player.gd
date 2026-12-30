extends CharacterBody2D

@export var speed = 300.0
@export var accel = 15.0
@export var jump_velocity = 1000.0
@export var gravity = 10.0
@export var terminal_velocity_y = 1000.0
@export var jump_release_velocity_multiplier = 0.5

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
		if velocity.y > terminal_velocity_y:
			velocity.y = terminal_velocity_y
	
	var direction = Input.get_axis("move_left", "move_right")
	
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * speed, accel * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, accel * delta)
	
	if Input.is_action_just_pressed("jump"):
		velocity.y = -jump_velocity
	if Input.is_action_just_released("jump"):
		# make jumps with adjustable height
		velocity.y *= jump_release_velocity_multiplier
	
	move_and_slide()
