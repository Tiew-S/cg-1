extends Area2D
class_name Bullet

@export var speed: float = 90.0;
var direction: Vector2;
var hit_flag: bool = false;

func _physics_process(delta: float) -> void:
	if !hit_flag:
		position += direction * speed * delta
		$SquareTrail.set_second_square_position(-direction * 5)
	for b in get_overlapping_bodies():
		if b == get_parent():
			continue
		if !hit_flag:
			if b is Player:
				b.crash()
			hit_flag = true
			$AnimationPlayer.play("explode")
			$BulletHit.pitch_scale = randf_range(0.9, 1.1)
			$BulletHit.play()
			$AnimationPlayer.animation_finished.connect(func(__): queue_free())
			
