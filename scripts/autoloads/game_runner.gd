extends Node

signal day_started(day:int)

@export var welcome_email:MailContents
@export var day1_email:MailContents
@export var day2_email:MailContents
@export var day3_email:MailContents
@export var day4_email:MailContents
@export var day5_email:MailContents

var day := 0	# 0 means not running
var tasks:Array[WorkTask]

var task_idx := -1
var queued_tasks:Array[WorkTask]
var queued_tasks_time:PackedFloat32Array

var days_incomplete := 0

func _ready() -> void:
	Global.day_finished.connect(_day_finished)

func _process(_dt: float) -> void:
	if task_idx == -1: return
	if !Global.working: return
	if Global.day_progress >= queued_tasks_time[task_idx]:
		new_task(queued_tasks[task_idx])

		if task_idx >= queued_tasks.size() - 1:
			task_idx = -1
		else:
			task_idx += 1

func _day_finished() -> void:
	if Global.work_progress < 1:
		days_incomplete += 1
	if days_incomplete >= 2:
		get_tree().change_scene_to_file("uid://cpd2y15cs58oi")	# lose screen
		return

	if day == 5:
		print("game finished")
		get_tree().change_scene_to_file("uid://d34r3wk2761dh")	# win screen
	else:
		get_tree().change_scene_to_file("uid://3vvlj3tqqerf")	# not work screen

func start_game(change_scene: bool = true) -> void:
	days_incomplete = 0
	day = 1
	if change_scene: get_tree().change_scene_to_file("uid://ccuv52nbiseuw")
	queued_tasks.clear()
	queued_tasks_time.clear()
	day_1()

func next_day() -> void:
	day += 1
	queued_tasks.clear()
	queued_tasks_time.clear()
	get_tree().change_scene_to_file("uid://ccuv52nbiseuw")	# office scene
	call("day_%s" % day)

func day_1() -> void:
	task_idx = 0
	spawn_tasks(8, 10)
	day_started.emit(1)
	Global.start_day()
	await wait(1)
	MailService.recieve_mail(day1_email)
	await wait(5)
	MailService.recieve_mail(welcome_email)
	# new_task(VerificationTask.new())


func day_2() -> void:
	task_idx = 0
	spawn_tasks(8, 10)
	day_started.emit(2)
	Global.start_day()
	await wait(1)
	MailService.recieve_mail(day2_email)

func day_3() -> void:
	task_idx = 0
	spawn_tasks(9, 11)
	day_started.emit(3)
	Global.start_day()
	await wait(1)
	MailService.recieve_mail(day3_email)

func day_4() -> void:
	task_idx = 0
	spawn_tasks(10, 12)
	day_started.emit(4)
	Global.start_day()
	await wait(1)

	MailService.recieve_mail(day4_email)

func day_5() -> void:
	task_idx = 0
	spawn_tasks(12, 14)
	day_started.emit(5)
	await wait(1)
	MailService.recieve_mail(day5_email)
	Global.start_day()

func wait(t: float) -> void:
	await get_tree().create_timer(t).timeout

func new_task(task:WorkTask) -> void:
	task.completed.connect(task_completed.bind(task))
	task.initialize()
	tasks.append(task)

func task_completed(task:WorkTask) -> void:
	tasks.erase(task)
	print("completed task %s" % task)

func spawn_tasks(_min:int, _max:int) -> void:
	var t := randi_range(_min, _max)
	for i in t:
		var rnd := randf() * 0.8
		# print(rnd)
		queued_tasks_time.append(rnd)
		queued_tasks.append(VerificationTask.new())
	queued_tasks_time.sort()
