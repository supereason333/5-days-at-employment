extends Control

func _ready() -> void:
	if GameRunner.day == 0:
		GameRunner.start_game(false)

func _on_next_pressed() -> void:
	Global.end_day()

func _on_complete_pressed() -> void:
	Global.work_progress = 1
