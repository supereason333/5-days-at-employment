extends RigidBody3D
class_name Player

@export var disable_nodes:Array[Node]

@onready var cam_rotate:Node3D = $Rotate
@onready var cam_tilt:Node3D = $Rotate/Tilt
@onready var camera:Camera3D = %Camera

@export var sens := 0.001
@export var walk_speed := 3.0
@export var sprint_speed := 5.0
@export var response := 10.0
@export var max_force := 600.0

var pos_reset_queued := false
var reset_pos:Vector2

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	Global.player = self

func _physics_process(_dt: float) -> void:
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var target_speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var target_velocity := Vector3 (
		input_dir.x,
		0.0,
		input_dir.y
	) * target_speed

	target_velocity *= cam_rotate.transform.basis.inverse()

	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED: target_velocity = Vector3.ZERO

	var velocity_error := target_velocity - linear_velocity

	apply_central_force((velocity_error * response).limit_length(max_force))

func _unhandled_input(event: InputEvent) -> void:
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED: return
	if event is InputEventMouseMotion:
		cam_rotate.rotate(Vector3.UP, -event.screen_relative.x * sens)
		cam_tilt.rotation.x -= event.screen_relative.y * sens
		cam_tilt.rotation.x = clamp(cam_tilt.rotation.x, -PI/2, PI/2)

func set_disabled(disabled: bool) -> void:
	set_physics_process(!disabled)
	set_process(!disabled)
	set_process_unhandled_input(!disabled)
	set_process_input(!disabled)
	for node in disable_nodes:
		node.set_physics_process(!disabled)
		node.set_process(!disabled)
		node.set_process_unhandled_input(!disabled)
		node.set_process_input(!disabled)
