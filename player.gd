extends CharacterBody2D
class_name Player

var direction: Vector2 = Vector2.ZERO
@export var speed: int = 70
@export var increased_speed: int = 120
var increased_speed_time_left: float = 0.
var slowed_time_time_left: float = 0.
var crashed: bool = false
@export var fuel_max: float = 8.;
@export var fuel: float = 8.:
	set(new_fuel):
		fuel = clamp(0, new_fuel, fuel_max)

func move_toward_angle(from : float, to: float, delta : float):
	# https://github.com/godotengine/godot-proposals/issues/2074
	var ans = fposmod(to - from, TAU)
	if ans > PI:
		ans -= TAU
	return from + ans * delta
var sound_noise: FastNoiseLite = FastNoiseLite.new()
func _ready() -> void:
	sound_noise.noise_type = FastNoiseLite.TYPE_PERLIN
	sound_noise.frequency = 0.001
func _physics_process(delta: float) -> void:
	$CarEngine.volume_linear = move_toward($CarEngine.volume_linear, (velocity / speed).length(), 40.*delta) * 0.4
	$CarEngine.pitch_scale = move_toward($CarEngine.pitch_scale, (velocity / speed).length() + sound_noise.get_noise_1d(Time.get_ticks_msec()) + 0.5, delta)
	fuel -= delta
	increased_speed_time_left = max(0., increased_speed_time_left - delta)
	slowed_time_time_left = max(0., slowed_time_time_left - delta)
	
	if slowed_time_time_left > 0.:
		Engine.time_scale = 0.5
	else:
		Engine.time_scale = 1.0
	
	$FuelIndicator.frame = ceil(fuel)
	$DustParticles.amount_ratio = velocity.length() / speed
	if fuel > 0.:
		if Input.is_action_just_pressed("up"):
			if direction != -Vector2.UP:
				$CarEngine.pitch_scale = 1.8;
				direction = Vector2.UP
		if Input.is_action_just_pressed("left"):
			if direction != -Vector2.LEFT:
				$CarEngine.pitch_scale = 1.8;
				direction = Vector2.LEFT
		if Input.is_action_just_pressed("down"):
			if direction != -Vector2.DOWN:
				$CarEngine.pitch_scale = 1.8;
				direction = Vector2.DOWN
		if Input.is_action_just_pressed("right"):
			if direction != -Vector2.RIGHT:
				$CarEngine.pitch_scale = 1.8;
				direction = Vector2.RIGHT
				
	if !crashed:
		if fuel > 0.:
			velocity = direction * (increased_speed if increased_speed_time_left > 0. else speed)
		else:
			velocity = Vector2.ZERO
		rotation = move_toward_angle(rotation, direction.angle(), 50*delta)
	move_and_slide()

	$FuelIndicator.global_position = self.global_position
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var collider: Node2D = collision.get_collider()
		if collider.is_in_group("Crashable"):
			crash()

func crash():
	$Crash.pitch_scale = randf_range(0.8, 1.2)
	$Crash.play()
	Global.game.camera.trauma = 3.0;
	$CarCrashAnimations.global_position = self.global_position
	$CarCrashAnimations.visible = true
	$Sprite2D.visible = false
	$Shadow.visible = false
	$CarCrashAnimations.play("crash")
	await $CarCrashAnimations.animation_finished
	queue_free()
		
func get_fuel(amount: float):
	fuel += amount
