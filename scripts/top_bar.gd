extends HBoxContainer

@onready var time:Label = $TimeLabel
@onready var energy:ProgressBar = $Grid/Energy
@onready var progress:ProgressBar = $Grid/Progress

func _ready() -> void:
	energy.max_value = 1
	progress.max_value = 1

func _process(_delta: float) -> void:
	var hrs := (Global.time / 60)
	var mins := Global.time - 60 * int(hrs)
	if int(hrs) == 3:
		time.text = "12:%02d pm" % mins
	elif hrs > 3:
		time.text = "%02d:%02d pm" % [hrs - 3, mins]
	else:
		time.text = "%02d:%02d am" % [hrs + 9, mins]

	energy.value = Global.work_energy
	progress.value = Global.work_progress
