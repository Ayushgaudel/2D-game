extends AnimatedSprite2D

func _ready() -> void:
	play("dust_particle")
	animation_finished.connect(queue_free)
