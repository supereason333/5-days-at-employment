extends Node

const TLDS:Array[StringName] = [
	&"net",
	&"com",
	&"org",
	&"xyz",
	&"io"
]

const SIGNOFFS:Array[String] = [
	"Best",
	"Regards",
	"Best regards",
	"Thanks"
]

const GREETINGS:Array[String] = [
	"Hey",
	"Afternoon",
	"Morning",
	"Wazzup",
	"Whats cooking"
]

const NAMES:Array[StringName] = [
	&"John",
	&"Jamal",
	&"Jamie",
	&"Joshua",
	&"Jamelia",
	&"Jackson",
	&"Emily",
	&"Lucy",
	&"Sophia",
	&"Greta",
	&"Richard",
	&"Robert",
]

signal day_finished
signal boss_entered_office
signal boss_exited_office

var working := true

var time := 0.0
var day_progress := 0.0:
	get():
		if working: return clampf(time / 480, 0, 1)
		return 0.0

var work_progress := 0.0
var work_energy := 0.0

var current_computer_activity:StringName

func _ready() -> void:
	start_day()

func start_day() -> void:
	work_progress = 0
	work_energy = 1
	time = 0
	day_progress = 0
	working = true

func end_day() -> void:
	day_finished.emit()
	working = false

func _process(dt: float) -> void:
	if working:
		time += dt
		if time >= 480:	# 8 * 60
			end_day()

func rand_arr(arr:Array):
	return arr[randi_range(0, arr.size() - 1)]
