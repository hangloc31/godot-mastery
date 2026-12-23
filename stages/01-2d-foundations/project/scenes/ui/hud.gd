class_name HUD
extends CanvasLayer
## Heads-Up Display responsible for showing score, controls hint, and Game Over overlay.

signal restart_requested

@onready var _score_label: Label = %ScoreLabel
@onready var _game_over_panel: CenterContainer = %GameOverPanel
@onready var _final_score_label: Label = %FinalScoreLabel
@onready var _restart_button: Button = %RestartButton


func _ready() -> void:
	_restart_button.pressed.connect(_on_restart_button_pressed)
	show_playing()


func update_score(score: int) -> void:
	_score_label.text = "Score: %d" % score


func show_playing() -> void:
	_game_over_panel.visible = false


func show_game_over(final_score: int) -> void:
	_final_score_label.text = "Final Score: %d" % final_score
	_game_over_panel.visible = true
	_restart_button.grab_focus()


func _on_restart_button_pressed() -> void:
	restart_requested.emit()
