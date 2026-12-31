extends Area2D

@export var animation_player : AnimationPlayer 

func unclaim():
	animation_player.play("unclaim")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		animation_player.play("claim")
		body.save_checkpoint(self)
