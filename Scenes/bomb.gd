extends Area2D

var velocity : Vector2
var released = false

func release(velocity : Vector2):
	self.velocity = velocity
	released = true

func _physics_process(delta: float) -> void:
	position += velocity * delta


func _on_body_entered(body: Node2D) -> void:
	if not released:
		return
	
	queue_free()
