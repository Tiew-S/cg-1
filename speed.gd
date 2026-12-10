extends Item

@export var duration: float = 5.;

func collect(player: Player): 
	player.increased_speed_time_left += duration;
