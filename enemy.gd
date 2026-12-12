extends CharacterBody2D
class_name Enemy

@export var collisions: Array[CollisionShape2D]
@export var next_spawn_delay: float = 7.;
var spawned = false

func _ready() -> void:
	# SPAWN ANIMATION
	collisions.map(func(c: CollisionShape2D): c.disabled = true)
	visible = false
	for i in range(25):
		visible = !visible
		await get_tree().create_timer(0.05).timeout
	visible = true
	collisions.map(func(c: CollisionShape2D): c.disabled = false)
	spawned = true
	spawn()

func spawn() -> void:
	pass
