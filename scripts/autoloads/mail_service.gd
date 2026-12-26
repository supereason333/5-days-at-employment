extends Node

signal mail_sent(mail: MailContents)
signal mail_recieved(mail: MailContents)

func _ready() -> void:pass

func send_mail(mail: MailContents) -> void:
	if !mail.subject: mail.subject = "[No subject]"
	if !mail.contents: mail.contents = "bro did not bother writing anything :("
	if !mail.to: mail.to = "Nobody"
	mail_sent.emit(mail)

func recieve_mail(mail: MailContents) -> void:
	if !mail.subject: mail.subject = "[No subject]"
	if !mail.contents: mail.contents = "bro did not bother writing anything :("
	mail_recieved.emit(mail)
