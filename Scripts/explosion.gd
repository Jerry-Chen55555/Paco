extends Area2D

@export var boost_velocity_per_charge = 100.0
@export var base_boost_velocity = 200.0
@export var scale_per_charge = 0.2
@export var animation_player : AnimationPlayer

var current_charge = 0
var boost_velocity = 0

func create_with_charge(charge, scale_based_on_charge):
	current_charge = charge
	boost_velocity = base_boost_velocity + current_charge * boost_velocity_per_charge
	get_node("Sprite2D").scale = scale_based_on_charge
	
	animation_player.play("explode")
	
	var overlapping_bodies = get_overlapping_bodies()
	for body in overlapping_bodies:
		_on_body_entered(body)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		var direction = (body.global_position - global_position).normalized()
		body.boost(direction * boost_velocity)

func delete():
	call_deferred("queue_free")
