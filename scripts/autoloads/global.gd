extends Node

signal day_finished
signal boss_entered_office
signal boss_exited_office

var working := true

var time := 0.0

var work_progress := 0.0
var work_energy := 0.0

var current_computer_activity:StringName

func _ready() -> void:
	start_day()

func start_day() -> void:
	work_progress = 0
	work_energy = 1
	time = 0

func _process(dt: float) -> void:
	if working:
		time += dt
		if time >= 480:	# 8 * 60
			day_finished.emit()
			working = false
