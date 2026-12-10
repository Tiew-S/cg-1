extends Camera2D
class_name GameCamera

@export var camera_shake_strength: float = 1.0;
@export var trauma_decay: float = 10.0;
var trauma: float = 0.0;

func _process(delta: float) -> void:
	trauma = max(trauma - delta * trauma_decay, 0.)
	self.offset = Vector2(
		(randf() - 0.5) * camera_shake_strength * trauma ** 3,
		(randf() - 0.5) * camera_shake_strength * trauma ** 3
	)
