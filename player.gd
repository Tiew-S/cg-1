extends CharacterBody2D
class_name Player

var direction: Vector2 = Vector2.ZERO
var speed: int = 70
var crashed: bool = false

func _ready() -> void:
	Global.game.player = self

func move_toward_angle(from : float, to: float, delta : float):
	# https://github.com/godotengine/godot-proposals/issues/2074
	var ans = fposmod(to - from, TAU)
	if ans > PI:
		ans -= TAU
	return from + ans * delta

func _physics_process(delta: float) -> void:
	$DustParticles.amount_ratio = velocity.length() / speed
	if Input.is_action_just_pressed("up"):
		if direction != -Vector2.UP:
			direction = Vector2.UP
	if Input.is_action_just_pressed("left"):
		if direction != -Vector2.LEFT:
			direction = Vector2.LEFT
	if Input.is_action_just_pressed("down"):
		if direction != -Vector2.DOWN:
			direction = Vector2.DOWN
	if Input.is_action_just_pressed("right"):
		if direction != -Vector2.RIGHT:
			direction = Vector2.RIGHT
			
	if !crashed:
		velocity = direction * speed
		rotation = move_toward_angle(rotation, direction.angle(), 50*delta)
		move_and_slide()

	
	if get_slide_collision_count():
		$AnimatedSprite2D.visible = true
		$Sprite2D.visible = false
		$Shadow.visible = false
		$AnimatedSprite2D.play("crash")
		await $AnimatedSprite2D.animation_finished
		queue_free()
		
