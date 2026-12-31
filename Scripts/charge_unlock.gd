extends Area2D

@export var animation_player : AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.increase_max_charge()
	
	animation_player.play("collect")
	animation_player.speed_scale = 10
	Engine.time_scale = 0.1
	await animation_player.animation_finished
	Engine.time_scale = 1
	
	# Play some animation
	call_deferred("queue_free")
