extends Area2D

@export var fuel_amount: float = 5.;
var collected_flag: bool = false;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CollisionShape2D.disabled = true
	for i in range(15):
		$Fuel.visible = !$Fuel.visible
		$Shadow.visible = !$Fuel.visible
		await get_tree().create_timer(0.05).timeout

	$CollisionShape2D.disabled = false
	$Fuel.visible = true
	$Shadow.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for b in get_overlapping_bodies():
		if b is Player && !collected_flag:
			collected_flag = true
			b.get_fuel(fuel_amount)
			$CollisionShape2D.disabled = true
			$Fuel.visible = false
			$Shadow.visible = false
			await get_tree().create_timer(0.5).timeout
			self.global_position = Vector2(
				randi_range(8, 120),
				randi_range(8, 120)
			)
			for i in range(15):
				$Fuel.visible = !$Fuel.visible
				$Shadow.visible = !$Fuel.visible
				await get_tree().create_timer(0.05).timeout

			$CollisionShape2D.disabled = false
			$Fuel.visible = true
			$Shadow.visible = true
			collected_flag = false
			
