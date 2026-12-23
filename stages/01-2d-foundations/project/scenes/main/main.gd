extends Node2D
## Main game orchestrator for Neon Dodge.
## Follows "Call Down, Signal Up": listens to Player & HUD signals and commands child nodes.

enum GameState { PLAYING, GAME_OVER }

@export_group("Spawning")
@export var hazard_scene: PackedScene
@export var spawn_interval: float = 0.65
@export var hazard_speed_min: float = 220.0
@export var hazard_speed_max: float = 420.0
@export var aim_spread_radians: float = 0.35

var _state: GameState = GameState.PLAYING
var _elapsed_time: float = 0.0
var _score: int = 0

@onready var _hazards_container: Node2D = $Hazards
@onready var _player: Player = $Player
@onready var _spawn_location: PathFollow2D = $SpawnPath/SpawnLocation
@onready var _spawn_timer: Timer = $SpawnTimer
@onready var _hud: HUD = $HUD


func _ready() -> void:
	_player.hit.connect(_on_player_hit)
	_hud.restart_requested.connect(_start_new_game)
	_spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	_start_new_game()


func _process(delta: float) -> void:
	if _state != GameState.PLAYING:
		return

	_elapsed_time += delta
	var new_score: int = int(_elapsed_time * 10.0)
	if new_score != _score:
		_score = new_score
		_hud.update_score(_score)


func _unhandled_input(event: InputEvent) -> void:
	if _state == GameState.GAME_OVER and event.is_action_pressed("restart"):
		_start_new_game()


func _start_new_game() -> void:
	_clear_hazards()
	_elapsed_time = 0.0
	_score = 0
	_state = GameState.PLAYING

	var center: Vector2 = get_viewport_rect().size * 0.5
	_player.reset(center)
	_hud.update_score(0)
	_hud.show_playing()

	_spawn_timer.wait_time = spawn_interval
	_spawn_timer.start()


func _clear_hazards() -> void:
	for child: Node in _hazards_container.get_children():
		child.queue_free()


func _on_spawn_timer_timeout() -> void:
	if hazard_scene == null or _state != GameState.PLAYING:
		return

	_spawn_location.progress_ratio = randf()
	var spawn_pos: Vector2 = _spawn_location.global_position

	var direction_to_player: Vector2 = (_player.global_position - spawn_pos).normalized()
	var spread: float = randf_range(-aim_spread_radians, aim_spread_radians)
	var move_direction: Vector2 = direction_to_player.rotated(spread)
	var move_speed: float = randf_range(hazard_speed_min, hazard_speed_max)

	var hazard := hazard_scene.instantiate() as Hazard
	hazard.global_position = spawn_pos
	hazard.setup(move_direction, move_speed)
	_hazards_container.add_child(hazard)


func _on_player_hit() -> void:
	_state = GameState.GAME_OVER
	_spawn_timer.stop()
	_hud.show_game_over(_score)
