extends Area2D
class_name Item

@export var score: int = 0;
@export var delay: float = 0.5;
var collected_flag: bool = false;

func _ready() -> void:
	$CollisionShape2D.disabled = true
	for i in range(15):
		$Sprite2D.visible = !$Sprite2D.visible
		$Shadow.visible = !$Sprite2D.visible
		await get_tree().create_timer(0.05).timeout

	$CollisionShape2D.disabled = false
	$Sprite2D.visible = true
	$Shadow.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for b in get_overlapping_bodies():
		if b is Player && !collected_flag:
			$ItemPickup.pitch_scale = randf_range(0.7, 1.5)
			$ItemPickup.play()
			collected_flag = true
			Global.game.score += score
			collect(b)
			$CollisionShape2D.disabled = true
			$Sprite2D.visible = false
			$Shadow.visible = false
			await get_tree().create_timer(delay).timeout
			self.global_position = Vector2(
				randi_range(8, 120),
				randi_range(8, 120)
			)
			for i in range(15):
				$Sprite2D.visible = !$Sprite2D.visible
				$Shadow.visible = !$Sprite2D.visible
				if get_tree():
					await get_tree().create_timer(0.05).timeout

			$CollisionShape2D.disabled = false
			$Sprite2D.visible = true
			$Shadow.visible = true
			collected_flag = false
				
			

func collect(player: Player):
	pass
