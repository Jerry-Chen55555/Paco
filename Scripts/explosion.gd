extends Area2D

@export var boost_velocity_per_charge = 100.0
@export var base_boost_velocity = 200.0
@export var scale_per_charge = 0.2
@export var horizontal_velocity_multiplier = 0.25
@export var animation_player : AnimationPlayer

var current_charge = 0
var boost_velocity = 0

var already_hit = []

func create_with_charge(charge, scale_based_on_charge):
	current_charge = charge
	boost_velocity = base_boost_velocity + current_charge * boost_velocity_per_charge
	get_node("Sprite2D").scale = scale_based_on_charge
	get_node("Particles").scale = scale_based_on_charge
	get_node("CollisionShape2D").scale = scale_based_on_charge
	
	animation_player.play("explode")
	
	var overlapping_bodies = get_overlapping_bodies()
	for body in overlapping_bodies:
		_on_body_entered(body)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and not already_hit.has(body):
		already_hit.push_back(body)
		var direction = (body.global_position - global_position).normalized()
		var final_boost_velocity = direction * boost_velocity
		# extra horizontal component
		if (direction.x > 0):
			final_boost_velocity += Vector2(1,0) * boost_velocity * horizontal_velocity_multiplier
		else:
			final_boost_velocity += Vector2(-1,0) * boost_velocity * horizontal_velocity_multiplier
		
		body.boost(final_boost_velocity)

func delete():
	call_deferred("queue_free")
