extends Node2D
class_name Game

@export var player: Player
@export var camera: GameCamera
var score: int
var game_over: bool = false;


const COLUMN = preload("uid://cvl5e1k2k6m6d")
const DISC = preload("uid://bd3vh3xxehnuk")
const BOMB = preload("uid://d2fjylqg30cm1")
const URCHIN = preload("uid://b7j610qw4g1dy")

const ENEMIES = [
	COLUMN,
	DISC,
	BOMB,
	URCHIN
]

func _init() -> void:
	randomize()
	Global.game = self
	
func _ready() -> void:
	spawn(load("res://fuel.tscn").instantiate())
	for item in Global.items:
		spawn(load(item).instantiate())
	$ScoreTimer.timeout.connect(func(): if player: 
		score += 1;
		if score > Global.high_score:
			Global.high_score = score
)
		
	$GameOver.pressed.connect(func(): Global.switch_scene("res://game_lobby.tscn"))
	$SpawnTimer.timeout.connect(spawn_enemy)
	
func _process(delta: float) -> void:
	if !Global.game.player && !game_over:
		Engine.time_scale = 1.0
		game_over = true
		await get_tree().create_timer(1.0).timeout
		$GameOver/ScoreLabel.text = str(score)
		var money = int((score/60.)**2*40)
		$GameOver/MoneyLabel.text = "+" + str(money) + "$"
		Global.money += money
		$GameOver.visible = true
	
func spawn_enemy():
	if Global.game.player:
		var e = ENEMIES.pick_random().instantiate()
		$SpawnTimer.wait_time = e.next_spawn_delay
		spawn(e)

func spawn(object: Node2D):
	var spawn_pos = Vector2(
		randi_range(8, 120),
		randi_range(8, 120)
	)
	if player && object is Trophy:
		while (spawn_pos - player.global_position).length() < 48:
			spawn_pos = Vector2(
				randi_range(8, 120),
				randi_range(8, 120)
			)	
	object.global_position = spawn_pos
	add_child(object)
