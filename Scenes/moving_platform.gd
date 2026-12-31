extends AnimatableBody2D

@export var destination_node : Node2D
@export var duration = 0.5
@export var time_between = 0.5
@export var easing : Tween.EaseType
@export var transition_type : Tween.TransitionType

func _ready() -> void:
	var tween = create_tween().set_loops()
	tween.set_ease(easing)
	tween.set_trans(transition_type)
	var original_position = global_position
	var destination_position = destination_node.global_position
	tween.tween_property(self, "global_position", destination_position, duration)
	tween.tween_interval(time_between)
	tween.tween_property(self, "global_position", original_position, duration)
	tween.tween_interval(time_between)
