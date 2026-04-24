extends Control

@onready var final_score_label = $FinalScoreLabel

func _ready() -> void:
	final_score_label.text = "Your Final Score was: " + str(GameManager.last_score)

func _on_restart_button_pressed() -> void:
	GameManager.last_score = 0
	get_tree().change_scene_to_file("res://mainScene.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
