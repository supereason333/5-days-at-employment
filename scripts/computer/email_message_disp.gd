extends MarginContainer

@onready var from:Label = $PanelContainer/MarginContainer/VBoxContainer/From
@onready var subject:Label = $PanelContainer/MarginContainer/VBoxContainer/Subject
@onready var body:Label = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/MainMessage/PanelContainer/MarginContainer/Text

func open(mail: MailContents) -> void:
	from.text = mail.from
	subject.text = mail.subject
	body.text = mail.contents

	show()

func close() -> void:
	hide()
