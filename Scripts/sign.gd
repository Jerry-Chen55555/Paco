extends Area2D

@export var text : String = "Placeholder"
@export var text_label : RichTextLabel

func _ready() -> void:
	text_label.text = text

func _process(delta: float) -> void:
	var overlapping_bodies = get_overlapping_bodies()
	var player_in_sign = false
	for body in overlapping_bodies:
		if body.is_in_group("Player"):
			player_in_sign = true
	
	text_label.visible = player_in_sign
