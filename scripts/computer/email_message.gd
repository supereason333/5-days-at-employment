extends PanelContainer
class_name UIEmailMessage

signal open_message(msg: MailContents)

@onready var from:Label = $MarginContainer/HBoxContainer/VBoxContainer/From
@onready var subject:Label = $MarginContainer/HBoxContainer/VBoxContainer/Subject
@onready var check:CheckBox = $MarginContainer/HBoxContainer/CheckBox

var selected := false:
	set(value):
		selected = value
		check.button_pressed = value

var sent := false	# if its displaying a sent or recieved message
var message:MailContents = null

func _ready() -> void:
	if !message:
		queue_free()
		return
	if sent:
		from.text = "To: %s" % message.to
	else:
		from.text = "From: %s" % message.from
	subject.text = message.subject

func _view_pressed() -> void:
	open_message.emit(message)
	self_modulate = Color.GRAY

func _on_check_box_toggled(toggled_on: bool) -> void:
	selected = toggled_on
