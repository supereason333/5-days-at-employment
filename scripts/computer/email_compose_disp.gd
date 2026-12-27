extends MarginContainer

@onready var to:LineEdit = $PanelContainer/MarginContainer/VBoxContainer/To
@onready var subject:LineEdit = $PanelContainer/MarginContainer/VBoxContainer/Subject
@onready var body:TextEdit = $PanelContainer/MarginContainer/VBoxContainer/Body
@onready var err:Label = $PanelContainer/MarginContainer/VBoxContainer/PanelContainer/ErrLabel
@onready var err_hide_timer:Timer = $Timer

var send_to:String = ""

func _on_visibility_changed() -> void:
	if visible:
		if send_to:
			to.text = send_to
			send_to = ""
		else: to.text = ""
		subject.text = ""
		body.text = ""

func _on_send_pressed() -> void:
	var msg := MailContents.new()
	msg.to = to.text
	msg.subject = subject.text
	msg.contents = body.text
	MailService.send_mail(msg)
	hide()

func _on_close_pressed() -> void:
	hide()
