extends Line2D

@export var max_points = 20

func _ready() -> void:
	top_level = true

func _physics_process(delta: float) -> void:
	add_point(get_parent().global_position)
	if get_point_count() > max_points:
		remove_point(0)
