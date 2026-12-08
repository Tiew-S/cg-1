extends CharacterBody2D
class_name Player

var direction: Vector2 = Vector2.ZERO
@export var speed: int = 70
var crashed: bool = false
@export var fuel_max: float = 8.;
@export var fuel: float = 8.:
	set(new_fuel):
		fuel = clamp(0, new_fuel, fuel_max)

func _ready() -> void:
	Global.game.player = self

func move_toward_angle(from : float, to: float, delta : float):
	# https://github.com/godotengine/godot-proposals/issues/2074
	var ans = fposmod(to - from, TAU)
	if ans > PI:
		ans -= TAU
	return from + ans * delta

func _physics_process(delta: float) -> void:
	fuel -= delta
	
	$FuelIndicator.frame = ceil(fuel)
	$DustParticles.amount_ratio = velocity.length() / speed
	if fuel > 0.:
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
		if fuel > 0.:
			velocity = direction * speed
		else:
			velocity = Vector2.ZERO
		rotation = move_toward_angle(rotation, direction.angle(), 50*delta)
	move_and_slide()

	$FuelIndicator.global_position = self.global_position
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider is Enemy || collider is Borders:
			crash()

func crash():
	$CarCrashAnimations.visible = true
	$Sprite2D.visible = false
	$Shadow.visible = false
	$CarCrashAnimations.play("crash")
	await $CarCrashAnimations.animation_finished
	queue_free()
		
func get_fuel(amount: float):
	fuel += amount
