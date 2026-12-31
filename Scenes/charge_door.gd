extends StaticBody2D

@export var text_label : RichTextLabel
@export var charge = 0

func break_door():
	#play some anims
	call_deferred("queue_free")

func _ready() -> void:
	text_label.text = str(charge)
