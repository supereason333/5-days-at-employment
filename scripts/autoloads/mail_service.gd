extends Node

signal mail_sent(mail: MailContents)
signal mail_recieved(mail: MailContents)

func _ready() -> void:
	var mail := MailContents.new()
	mail.from = "adwad@gaw.com"
	mail.subject = "Email subject"
	mail.contents = \
	"""wadawda
	awd
	awdwdwdawdawdawdawdihrfipefefdf
	awdsfeerijeqprfd
	awd
	rerifjreo"""
	await get_tree().create_timer(3).timeout
	mail_recieved.emit(mail)

func send_mail(mail: MailContents) -> void:
	mail_sent.emit(mail)

func recieve_mail(mail: MailContents) -> void:
	mail_recieved.emit(mail)
