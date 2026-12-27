extends MarginContainer

@onready var from:Label = $PanelContainer/MarginContainer/VBoxContainer/From
@onready var to:Label = $PanelContainer/MarginContainer/VBoxContainer/To
@onready var subject:Label = $PanelContainer/MarginContainer/VBoxContainer/Subject
@onready var body:TextEdit = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/MainMessage/PanelContainer/MarginContainer/Text

var mail: MailContents

func open(_mail: MailContents) -> void:
	mail = _mail
	from.text = "From: %s" % mail.from
	to.text = "To: %s" % mail.to
	subject.text = mail.subject
	body.text = mail.contents

	show()

func close() -> void:
	hide()

func _on_reply_pressed() -> void:
	close()
	var compose_disp:Control = $"../ComposeDisp"
	compose_disp.send_to = mail.from
	compose_disp.show()
