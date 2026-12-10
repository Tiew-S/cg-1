extends Node2D

@export var price: int;
@export var item_texture: CompressedTexture2D
@export var item_path: String

func _ready() -> void:
	$PriceLabel.text = str(price) + "$"
	$Sprite2D.texture = item_texture
	$TextureButton.pressed.connect(func(): Global.items.append(item_path); Global.money -= price)

func _process(delta: float) -> void:
	$TextureButton.disabled = Global.money < price
	if item_path in Global.items:
		$TextureButton.visible = false
		$PriceLabel.visible = false
		$Check.visible = true
		
