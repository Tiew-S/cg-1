extends Enemy

@export var speed: int = 400;


func _physics_process(delta: float) -> void:
	velocity *= 0.02**delta
	move_and_slide()

func attack():
	randomize()
	if spawned && Global.game.player:
		var player_global_pos = Global.game.player.global_position
		$Aim.visible = false
		for i in range(5):
			$Aim.points = [Vector2.ZERO, (player_global_pos - self.global_position + Vector2(randf()-0.5, randf()-0.5)*30)*300]
			$Aim.visible = !$Aim.visible
			await get_tree().create_timer(0.05).timeout
		$Aim.visible = false
		self.velocity = (player_global_pos - self.global_position).normalized() * speed
