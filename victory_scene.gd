extends Node2D

func _ready() -> void:
	$AnimatedSprite2D.play("victory")
	$AnimatedSprite2D.animation_finished.connect(func(): Global.switch_scene("res://main_menu.tscn")
)
