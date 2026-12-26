extends Node

signal mail_sent(mail: MailContents)
signal mail_recieved(mail: MailContents)

func _ready() -> void:pass

func send_mail(mail: MailContents) -> void:
	mail_sent.emit(mail)

func recieve_mail(mail: MailContents) -> void:
	mail_recieved.emit(mail)
