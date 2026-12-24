extends Node2D

@onready var office_door:Node2D = $OfficeDoor
@onready var corredor:Node2D = $Corredor
@onready var boss_door:Node2D = $BossDoor
@onready var office:Node2D = $Office
@onready var boss:Node2D = $Boss

var boss_office_pos:Vector2

var speed := 70.0

func _ready() -> void:
	boss_office_pos = boss.position

	await wait(randf_range(30, 60))

	move()

func move() -> void:
	while true:
		await goto(boss_door.position)
		await goto(corredor.position)
		await goto(office_door.position)
		await wait(randf_range(1, 5))
		if randi_range(0, 1):	# go inside
			await goto(office.position)
			Global.boss_entered_office.emit()
			await wait(randf_range(1, 5))
			Global.boss_exited_office.emit()
			await goto(office_door.position)
		await goto(corredor.position)
		await goto(boss_door.position)
		await goto(boss_office_pos)
		await wait(randf_range(10, 60))


func goto(vec: Vector2) -> void:
	var d := boss.position.distance_to(vec)
	var t := d / speed
	await get_tree().create_tween().tween_property(boss, "position", vec, t).finished

func wait(t: float) -> void:
	await get_tree().create_timer(t).timeout
