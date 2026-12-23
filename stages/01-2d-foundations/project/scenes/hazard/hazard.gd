class_name Hazard
extends Area2D
## Linearly moving neon hazard that triggers a hit on contact with the Player.

@export var spin_speed: float = 4.5

var _direction: Vector2 = Vector2.RIGHT
var _speed: float = 260.0

@onready var _visual: Polygon2D = $Visual
@onready var _screen_notifier: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	_screen_notifier.screen_exited.connect(_on_screen_exited)


func _physics_process(delta: float) -> void:
	global_position += _direction * _speed * delta
	_visual.rotation += spin_speed * delta


func setup(move_direction: Vector2, move_speed: float) -> void:
	_direction = move_direction.normalized()
	_speed = move_speed


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		(body as Player).take_hit()
		queue_free()


func _on_screen_exited() -> void:
	queue_free()
