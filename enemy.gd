extends CharacterBody2D
class_name Enemy

@export var visual: Node2D
@export var collisions: Array[CollisionShape2D]
var spawned = false

func _ready() -> void:
	# SPAWN ANIMATION
	collisions.map(func(c: CollisionShape2D): c.disabled = true)
	visual.visible = false
	for i in range(15):
		visual.visible = !visual.visible
		await get_tree().create_timer(0.05).timeout
	visual.visible = true
	collisions.map(func(c: CollisionShape2D): c.disabled = false)
	spawned = true
