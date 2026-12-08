extends Node2D
class_name Game

var player: Player

const COLUMN = preload("uid://cvl5e1k2k6m6d")
const DISC = preload("uid://bd3vh3xxehnuk")
const ENEMIES = [
	COLUMN,
	DISC
]

func _init() -> void:
	randomize()
	Global.game = self
	
func _ready() -> void:
	spawn(ENEMIES.pick_random().instantiate())
	$SpawnTimer.timeout.connect(func(): spawn(ENEMIES.pick_random().instantiate()))

func spawn(object: Node2D):
	var spawn_pos = Vector2(
		randi_range(8, 120),
		randi_range(8, 120)
	)
	object.global_position = spawn_pos
	add_child(object)
