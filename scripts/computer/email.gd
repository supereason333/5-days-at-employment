extends PanelContainer

const EMAIL_DISP:PackedScene = preload("uid://ca5crmhkrwclb")

@onready var inbox:VBoxContainer = %InboxMain
@onready var sent:VBoxContainer = %SentMain

func _ready() -> void:
	MailService.mail_sent.connect(_on_mail_sent)
	MailService.mail_recieved.connect(_on_mail_recieved)

func _on_mail_sent(mail: MailContents) -> void:
	var new: UIEmailMessage = EMAIL_DISP.instantiate()
	new.sent = true
	new.message = mail
	new.open_message.connect(open_mail)
	sent.add_child(new)

func _on_mail_recieved(mail: MailContents) -> void:
	var new: UIEmailMessage = EMAIL_DISP.instantiate()
	new.message = mail
	new.open_message.connect(open_mail)
	inbox.add_child(new)

func open_mail(mail: MailContents) -> void:
	$MessageDisp.open(mail)

func _delete_sent_selected() -> void:
	for msg in sent.get_children():
		if msg is UIEmailMessage:
			if msg.selected:
				msg.queue_free()

func _delete_inbox_selected() -> void:
	for msg in inbox.get_children():
		if msg is UIEmailMessage:
			if msg.selected:
				msg.queue_free()

func _select_all_sent(toggled_on: bool) -> void:
	for msg in sent.get_children():
		if msg is UIEmailMessage:
			msg.selected = toggled_on

func _select_all_inbox(toggled_on: bool) -> void:
	for msg in inbox.get_children():
		if msg is UIEmailMessage:
			msg.selected = toggled_on

func _on_composed_pressed() -> void:
	$ComposeDisp.show()
