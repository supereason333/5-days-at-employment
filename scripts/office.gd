extends Control

func _ready() -> void:
	if GameRunner.day == 0:
		GameRunner.start_game(false)
