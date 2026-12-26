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

func _ready() -> void:
	Global.day_finished.connect(_day_finished)

func _day_finished() -> void:
	if day == 5:
		print("game finished")
		get_tree().change_scene_to_file("uid://d34r3wk2761dh")	# win screen
	else:
		get_tree().change_scene_to_file("uid://3vvlj3tqqerf")	# not work screen

func start_game(change_scene: bool = true) -> void:
	day = 1
	if change_scene: get_tree().change_scene_to_file("uid://ccuv52nbiseuw")
	day_1()

func next_day() -> void:
	day += 1
	get_tree().change_scene_to_file("uid://ccuv52nbiseuw")	# office scene
	call("day_%s" % day)

func day_1() -> void:
	day_started.emit(1)
	Global.start_day()
	await wait(1)
	MailService.recieve_mail(day1_email)
	await wait(5)
	MailService.recieve_mail(welcome_email)
	new_task(VerificationTask.new())

func day_2() -> void:
	day_started.emit(2)
	Global.start_day()
	await wait(1)
	MailService.recieve_mail(day2_email)

func day_3() -> void:
	day_started.emit(3)
	Global.start_day()
	await wait(1)
	MailService.recieve_mail(day3_email)

func day_4() -> void:
	day_started.emit(4)
	Global.start_day()
	await wait(1)
	MailService.recieve_mail(day4_email)

func day_5() -> void:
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
