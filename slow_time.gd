extends Item


func collect(player: Player):
	player.slowed_time_time_left = 3.0
	for i in range(2):
		Global.game.spawn_enemy()
