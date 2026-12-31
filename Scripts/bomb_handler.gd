extends Node2D

const bomb_preload = preload("res://Scenes/bomb.tscn")

@export var scale_per_charge = 0.25
@export var bomb_speed = 500.0
@export var follow_camera = true

var current_charge = 0
@export var max_charge = 1
var bomb : Area2D

func increase_max_charge():
	max_charge += 1

func _process(_delta: float) -> void:
	# follow camera
	if follow_camera:
		var radius = 25.0
		var direction = (get_global_mouse_position() - get_parent().global_position).normalized()
		global_position = get_parent().global_position + direction * radius
	
	# process input
	if Input.is_action_just_pressed("charge"):
		charge()
	if Input.is_action_just_pressed("release") and current_charge != 0:
		release()
	

func charge():
	if max_charge == 0:
		return
	if current_charge == 0:
		bomb = bomb_preload.instantiate()
		self.add_child(bomb)
		current_charge += 1
	elif current_charge < max_charge:
		bomb.get_node("Sprite2D").scale += Vector2(1, 1) * scale_per_charge 
		current_charge += 1

func release():
	var direction = (get_global_mouse_position() - global_position).normalized()
	bomb.release(direction * bomb_speed, current_charge)
	bomb = null
	
	current_charge = 0
