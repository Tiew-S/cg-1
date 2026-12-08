extends ProgressBar

func _ready() -> void:
	self.max_value = get_parent().fuel_max
	
func _process(delta: float) -> void:
	if Global.game.player:
		self.value =  Global.game.player.fuel
	else:
		self.value = 0
