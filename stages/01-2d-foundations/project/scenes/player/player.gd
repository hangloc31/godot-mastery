class_name Player
extends CharacterBody2D
## 2D top-down player controller with smooth acceleration, friction, and screen clamping.

signal hit

@export_group("Movement")
@export var max_speed: float = 380.0
@export var acceleration: float = 2400.0
@export var friction: float = 2000.0
@export var screen_margin: float = 24.0

var _is_alive: bool = true

@onready var _collision_shape: CollisionShape2D = $CollisionShape2D


func _physics_process(delta: float) -> void:
	if not _is_alive:
		return

	var input_direction: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	if input_direction != Vector2.ZERO:
		velocity = velocity.move_toward(input_direction * max_speed, acceleration * delta)
		rotation = lerp_angle(rotation, input_direction.angle(), 14.0 * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

	move_and_slide()
	_clamp_to_viewport()


func reset(start_position: Vector2) -> void:
	global_position = start_position
	velocity = Vector2.ZERO
	rotation = -PI * 0.5
	_is_alive = true
	visible = true
	_collision_shape.set_deferred("disabled", false)


func take_hit() -> void:
	if not _is_alive:
		return

	_is_alive = false
	velocity = Vector2.ZERO
	visible = false
	_collision_shape.set_deferred("disabled", true)
	hit.emit()


func _clamp_to_viewport() -> void:
	var viewport_size: Vector2 = get_viewport_rect().size
	global_position = global_position.clamp(
		Vector2(screen_margin, screen_margin),
		viewport_size - Vector2(screen_margin, screen_margin)
	)
