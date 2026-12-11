extends Area2D
class_name Trophy

var spawned = false
@onready var pebbles = [
	$Pebble,
	$Pebble2,
	$Pebble3,
	$Pebble4,
]
@export var pebble_speed: float = 100.;
var velocity: Vector2 = Vector2.ZERO;

func _ready() -> void:
	#var collisions = [
		#$CollisionShape2D,
		#$Pebble/CollisionShape2D,
		#$Pebble2/CollisionShape2D,
		#$Pebble3/CollisionShape2D,
		#$Pebble4/CollisionShape2D
	#]
	#collisions.map(func(c: C
	#for i in range(25)ollisionShape2D): c.disabled = true)
	#visible = false:
		#visible = !visible
		#await get_tree().create_timer(0.05).timeout
	#visible = true
	#collisions.map(func(c: CollisionShape2D): c.disabled = false)
	spawned = true
	
var time: float = 0.0;
func _physics_process(delta: float) -> void:
	if spawned && Global.game.player:
		velocity = (Global.game.player.global_position - self.global_position).normalized() * 30.
	if spawned:
		time += delta
	for pebble_i in range(len(pebbles)):
		var pebble = pebbles[pebble_i]
		$PebblePath/PathFollow2D.progress_ratio = float(pebble_i) / len(pebbles)
		$PebblePath/PathFollow2D.progress += time * pebble_speed
		pebble.position = $PebblePath/PathFollow2D.position
	for b in get_overlapping_bodies():
		if b is Player:
			Global.game_won = true
			Global.switch_scene("res://victory_scene.tscn")
	position += velocity * delta
	
