extends Area2D

const explosion_preload = preload("res://Scenes/explosion.tscn")

var velocity : Vector2
var released = false
var current_charge = 0

func release(release_velocity : Vector2, charge):
	velocity = release_velocity
	self.current_charge = charge
	released = true
	
	var overlapping_bodies = get_overlapping_bodies()
	print(overlapping_bodies)
	for body in overlapping_bodies:
		if body.is_in_group("ChargeDoor"):
			if (current_charge >= body.charge):
				body.break_door()
				return
		
		create_explosion()
		call_deferred("queue_free")
		return

func _physics_process(delta: float) -> void:
	position += velocity * delta


func _on_body_entered(body: Node2D) -> void:
	if not released:
		return
	
	if body.is_in_group("ChargeDoor"):
		if (current_charge >= body.charge):
			body.break_door()
			return
	
	create_explosion()
	call_deferred("queue_free")

func create_explosion():
	var explosion = explosion_preload.instantiate()
	explosion.global_position = global_position
	explosion.create_with_charge(current_charge, get_node("Sprite2D").scale)
	get_tree().current_scene.add_child.call_deferred(explosion)


func _on_area_entered(area: Area2D) -> void:
	if not released:
		return
	
	create_explosion()
	call_deferred("queue_free")
