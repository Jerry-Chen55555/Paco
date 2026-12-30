extends CharacterBody2D

@export var speed = 300.0
@export var accel = 15.0
@export var jump_velocity = 1000.0
@export var gravity = 10.0
@export var terminal_velocity_y = 1000.0
@export var jump_release_velocity_multiplier = 0.5

@export var animation_player : AnimationPlayer

var checkpoint = Vector2(0.0, 0.0)

var can_move = true
var can_jump = true
var frozen = false

func die():
	can_move = false
	can_jump = false
	frozen = true
	animation_player.play("die")
	
	await animation_player.animation_finished
	
	animation_player.play("RESET")
	global_position = checkpoint
	can_move = true
	can_jump = true
	frozen = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
		if velocity.y > terminal_velocity_y:
			velocity.y = terminal_velocity_y
	
	var direction = Input.get_axis("move_left", "move_right")
	
	if direction != 0 and can_move:
		velocity.x = move_toward(velocity.x, direction * speed, accel * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, accel * delta)
	
	if Input.is_action_just_pressed("jump") and can_jump:
		velocity.y = -jump_velocity
	
	if Input.is_action_just_released("jump"):
		# make jumps with adjustable height
		velocity.y *= jump_release_velocity_multiplier
	
	if not frozen:
		move_and_slide()
