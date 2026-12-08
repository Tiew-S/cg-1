extends Node2D
class_name SquareTrail

@export var square_size: float = 16;
@export var color: Color = 16;

func _ready() -> void:
	for s in [$Square1, $Square2, $ConnectorTop, $ConnectorRight, $ConnectorBottom, $ConnectorLeft]:
		s.color = color
	$Square1.polygon = [
		Vector2(-square_size/2, -square_size/2),
		Vector2(square_size/2, -square_size/2),
		Vector2(square_size/2, square_size/2),
		Vector2(-square_size/2, square_size/2),
	]
	$Square2.polygon = [
		Vector2(-square_size/2, -square_size/2),
		Vector2(square_size/2, -square_size/2),
		Vector2(square_size/2, square_size/2),
		Vector2(-square_size/2, square_size/2),
	]

func set_second_square_position(pos: Vector2):
	$Square2.position = pos
	
func get_second_square_position():
	return $Square2.position

func _process(delta: float) -> void:
	if $Square1.polygon && $Square2.polygon:
		$ConnectorTop.polygon = [
			$Square1.polygon[0],
			$Square1.polygon[1],
			$Square2.polygon[1] + $Square2.position,
			$Square2.polygon[0] + $Square2.position
		]
		$ConnectorRight.polygon = [
			$Square1.polygon[1],
			$Square1.polygon[2],
			$Square2.polygon[2] + $Square2.position,
			$Square2.polygon[1] + $Square2.position
		]
		$ConnectorBottom.polygon = [
			$Square1.polygon[2],
			$Square1.polygon[3],
			$Square2.polygon[3] + $Square2.position,
			$Square2.polygon[2] + $Square2.position
		]
		$ConnectorLeft.polygon = [
			$Square1.polygon[3],
			$Square1.polygon[0],
			$Square2.polygon[0] + $Square2.position,
			$Square2.polygon[3] + $Square2.position
		]
