extends Item

@export var fuel_amount: float = 4.;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func collect(player: Player):
	player.get_fuel(fuel_amount)
