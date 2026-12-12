extends Enemy

@export var speed: int = 400;

func _physics_process(delta: float) -> void:
	velocity *= 0.02**delta
	move_and_slide()
	
@export var square_trail: SquareTrail 
@export var trail_length: int = 30;
	
func _process(delta: float) -> void:
	if square_trail:
		square_trail.set_second_square_position(square_trail.get_second_square_position() + -velocity * delta)
		square_trail.set_second_square_position(square_trail.get_second_square_position() * 0.0002**delta)
			
func attack():
	randomize()
	if spawned && Global.game.player:
		var player_global_pos = Global.game.player.global_position
		$Aim.visible = false
		$ColumnLaser.pitch_scale = randf_range(0.9, 1.1)
		for i in range(5):
			$ColumnLaser.play()
			$Aim.points = [Vector2.ZERO, (player_global_pos - self.global_position + Vector2(randf()-0.5, randf()-0.5)*30)*300]
			$Aim.visible = !$Aim.visible
			await get_tree().create_timer(0.05).timeout
		$Aim.visible = false
		Global.game.camera.trauma = 2.0;
		self.velocity = (player_global_pos - self.global_position).normalized() * speed
		$ColumnSlide.pitch_scale = randf_range(0.9, 1.1)
		$ColumnSlide.play()
