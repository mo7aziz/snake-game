class_name HUD
extends CanvasLayer

@onready var score: Label = $Panel/HBoxContainer/VBoxContainer/Score
@onready var high_score: Label = $Panel/HBoxContainer/VBoxContainer/HighScore
@onready var exit_button: Button = $Panel/HBoxContainer/VBoxContainer/MarginContainer/GridContainer/ExitButton
@onready var restart_button: Button = $Panel/HBoxContainer/VBoxContainer/MarginContainer/GridContainer/RestartButton

func set_score(score_n : int):
	score.text = "Score: " + str(score_n)

func set_high_score(score_n : int):
	high_score.text = "High Score: " + str(score_n)

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func _on_exit_button_pressed() -> void:
	get_tree().quit()

func _notification(what: int) -> void:
	match what:
		NOTIFICATION_ENTER_TREE:
			get_tree().paused = true
		NOTIFICATION_EXIT_TREE:
			get_tree().paused = false
