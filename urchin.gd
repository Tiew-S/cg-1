extends Enemy

const BULLET = preload("uid://wc83hbdch1jw")

var anim_played_flag: bool = false
func _physics_process(delta: float) -> void:
	if Global.game.player && spawned:
		if !anim_played_flag:
			anim_played_flag = true;
			$CollisionShape2D.disabled = true
			$UrchinShoot.pitch_scale = randf_range(0.9, 1.1)
			$UrchinShoot.play()
			$ExplodeAnimation.play("explode")
			await get_tree().create_timer(0.1).timeout
			for i in range(8):
				var direction = 2.*PI/8.*i
				var b: Bullet = load("res://bullet.tscn").instantiate()
				b.direction = Vector2.from_angle(direction)
				b.global_position = self.global_position
				add_sibling(b)
			queue_free()
			
		$Visual.position = Vector2(randf_range(-1, 1), randf_range(-1, 1))
		
	move_and_slide()
