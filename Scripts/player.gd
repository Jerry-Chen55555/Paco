extends CharacterBody2D

@export var speed = 300.0
@export var accel = 15.0
@export var jump_velocity = 1000.0
@export var gravity = 10.0
@export var terminal_velocity_y = 1000.0
@export var jump_release_velocity_multiplier = 0.5
@export var bomb_jump_drag_multiplier = 0.5
@export var coyote_time = 0.15
@export var bomb_jump_no_friction_time = 0.15
@export var bomb_jump_freeze_duration = 0.15
@export var death_plane_y = 7500

@export var animation_player : AnimationPlayer
@export var player_sprite : Sprite2D
@export var bomb_holder : Node2D

@export var initial_checkpoint : Area2D

@onready var checkpoint = initial_checkpoint

func _ready() -> void:
	print(get_viewport().get_visible_rect().size)

var can_move = true
var can_jump = true
var frozen = false

var in_bomb_jump = false

var next_coyote_time = 0
var next_bomb_jump_no_friction_time = 0

func engine_time():
	return Time.get_ticks_msec() / 1000.0

func increase_max_charge():
	bomb_holder.increase_max_charge()

func boost(boost_velocity):
	get_tree().paused = true
	await get_tree().create_timer(bomb_jump_freeze_duration).timeout
	get_tree().paused = false
	
	in_bomb_jump = true
	next_bomb_jump_no_friction_time = engine_time() + bomb_jump_no_friction_time
	
	if Input.is_action_pressed("jump"):
		boost_velocity.y += -jump_velocity * 0.25
	var x_add = Vector2(1,0) * velocity.x * 0.25
	velocity = boost_velocity + x_add

func die():
	can_move = false
	can_jump = false
	frozen = true
	animation_player.play("die")
	
	await animation_player.animation_finished
	
	animation_player.play("RESET")
	global_position = checkpoint.global_position
	can_move = true
	can_jump = true
	frozen = false

func save_checkpoint(new_checkpoint):
	if new_checkpoint == checkpoint:
		return
	checkpoint.unclaim()
	checkpoint = new_checkpoint

# visual things
func _process(_delta: float) -> void:
	if abs(velocity.x) < 0.05:
		pass
	elif velocity.x > 0:
		player_sprite.flip_h = false
	else:
		player_sprite.flip_h = true

# movement
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
		if velocity.y > terminal_velocity_y:
			velocity.y = terminal_velocity_y
	
	var direction = Input.get_axis("move_left", "move_right")
	
	if direction != 0 and can_move:
		if not in_bomb_jump or sign(velocity.x) != sign(direction) or abs(velocity.x) < abs(direction * speed):
			velocity.x = move_toward(velocity.x, direction * speed, accel * delta)
	else:
		if in_bomb_jump or engine_time() < next_bomb_jump_no_friction_time:
			velocity.x = move_toward(velocity.x, 0, accel * 0.25 * delta)
		else:
			velocity.x = move_toward(velocity.x, 0, accel * delta)
	
	if Input.is_action_just_pressed("jump") and (is_on_floor() or (engine_time() < next_coyote_time and not in_bomb_jump)) and can_jump:
		velocity.y = -jump_velocity
	
	if Input.is_action_just_released("jump") and velocity.y < 0:
		# make jumps with adjustable height
		velocity.y *= jump_release_velocity_multiplier
	
	if not frozen:
		move_and_slide()
	
	if is_on_floor():
		next_coyote_time = engine_time() + coyote_time
		in_bomb_jump = false
	
	# death plane
	if global_position.y > death_plane_y:
		die()
