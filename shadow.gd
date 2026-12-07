extends Node2D

@export var sprite: Sprite2D
@export var length: int = 5
@export var dynamic: bool = false
var shadow_sprites: Array[Sprite2D]
const SHADOW_MATERIAL = preload("uid://dpf0o0eyi73ug")

func _ready() -> void:
	for i in range(length):
		var s = Sprite2D.new()
		s.texture = sprite.texture
		s.material = SHADOW_MATERIAL
		s.top_level = dynamic
		s.global_position = sprite.global_position + Vector2(-1, 1)*(i+1)
		if dynamic:
			s.rotation = sprite.rotation
		s.z_index = -10
		add_child(s)
		shadow_sprites.append(s)
		
		
func _process(delta: float) -> void:
	if dynamic:
		for i in len(shadow_sprites):
			var s = shadow_sprites[i]
			s.global_position = sprite.global_position + Vector2(-1, 1)*(i+1)
			s.global_rotation = sprite.global_rotation
			
	
