extends Camera2D

@export var mouse_influence = 0.1

func _process(_delta: float) -> void:
	var mouse_pos = get_global_mouse_position() - get_parent().global_position
	
	global_position = get_parent().global_position + mouse_pos * mouse_influence
