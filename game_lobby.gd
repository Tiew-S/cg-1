extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PlayButton.pressed.connect(func(): Global.switch_scene("res://game.tscn"))

func _process(delta: float) -> void:
	$MoneyLabel.text = str(Global.money)
