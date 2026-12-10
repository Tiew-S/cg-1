extends Node

var game: Game
@onready var current_scene: Node = get_parent().get_node("MainMenu")
var high_score: int = 0;
var money: int = 0;
var items: Array[String] = []
var game_won: bool = false;

func switch_scene(scene: String):
	var s = load(scene).instantiate()
	if current_scene:
		current_scene.queue_free()
		get_parent().remove_child(current_scene)
	add_sibling(s)
	current_scene = s
