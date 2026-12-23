extends Node

var player:Player

var working := false

var time := 0.0

var work_progress := 0.0
var work_energy := 0.0

func start_day() -> void:
	work_progress = 0
	work_energy = 1
	time = 0

func _process(dt: float) -> void:
	if working:
		time += dt
