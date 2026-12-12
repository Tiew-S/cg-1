extends Enemy

func _physics_process(delta: float) -> void:
	if Global.game.player && spawned:
		velocity = (Global.game.player.global_position - self.global_position).normalized() * 30.
	move_and_slide()

func spawn() -> void:
	if Global.game.player:
		$DiscSound.pitch_scale = randf_range(0.9, 1.1)
		$DiscSound.play()
