extends PanelContainer
class_name UIEmailMessage

signal open_message(msg: MailContents)

@onready var from:Label = $MarginContainer/HBoxContainer/From
@onready var subject:Label = $MarginContainer/HBoxContainer/Subject
@onready var check:CheckBox = $MarginContainer/HBoxContainer/CheckBox

var selected := false:
	set(value):
		selected = value
		check.button_pressed = value

var message:MailContents = null

func _ready() -> void:
	if !message:
		queue_free()
		return
	from.text = message.from
	subject.text = message.subject

func _view_pressed() -> void:
	open_message.emit(message)
	self_modulate = Color.GRAY

func _on_check_box_toggled(toggled_on: bool) -> void:
	selected = toggled_on
