extends Enemy

var exploded_flag: bool = false;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if spawned && !exploded_flag:
		exploded_flag = true
		$BombWarning.pitch_scale = randf_range(0.7, 1.5)
		$AnimationPlayer.play("explode")
		$AnimationPlayer.animation_finished.connect(func(__): queue_free())
		await get_tree().create_timer(1.0).timeout
		Global.game.camera.trauma = 3.0;
		$BombExplode.pitch_scale = randf_range(0.9, 1.1)
		$BombExplode.play()

	for b in $ExplosionArea.get_overlapping_bodies():
		if b is Player:
			b.crash()
