extends Node3D

@onready var camera:Camera3D = $CameraRotate/Camera3D

func _ready() -> void:
	set_disabled(true)

func _on_interact_area_triggered() -> void:
	camera.current = true
	Global.player.set_disabled(true)
	set_disabled(false)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("esc"):
		Global.player.camera.current = true
		Global.player.set_disabled(false)
		set_disabled(true)
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func set_disabled(disabled: bool) -> void:
	set_physics_process(!disabled)
	set_process(!disabled)
	set_process_unhandled_input(!disabled)
