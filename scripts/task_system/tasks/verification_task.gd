extends WorkTask
class_name VerificationTask

const DOMAINS:Array[StringName] = [
	&"jxtuy",
	&"compicom",
	&"telazine",
	&"jutzo",
	&"bellai",
	&"teloof"
]

const SUBDOMAINS:Array[StringName] = [
	&"ai.identify",
	&"verify",
	&"verification",
	&"identity",
	&"tracking",
	&"dpins"
]

var sender:StringName
var code:StringName
var site:StringName

func initialize() -> void:
	MailService.mail_sent.connect(mail_sent)

	var mail := MailContents.new()
	sender = Global.rand_arr(Global.NAMES)
	mail.from = &"%s@employment.net" % sender.to_lower()
	code = &"%06d" % randi_range(0, 999999)
	site = &"%s.%s.%s/verify" % [Global.rand_arr(SUBDOMAINS), Global.rand_arr(DOMAINS), Global.rand_arr(Global.TLDS)]
	mail.subject = "%s's verification" % sender
	print("New verification task")
	print(site)
	print(code)
	mail.contents = \
"""%s mc,

Hey, I need to log in, can you please visit %s and send me back the code,

%s,
%s""" \
	% [Global.rand_arr(Global.GREETINGS), site, Global.rand_arr(Global.SIGNOFFS), sender]

	MailService.recieve_mail(mail)

func mail_sent(mail: MailContents) -> void:
	if mail.to == &"%s@employment.net" % sender.to_lower():
		if mail.contents.contains(code):
			MailService.mail_sent.disconnect(mail_sent)
			is_completed = true
			Global.work_progress += 1.0 / GameRunner.queued_tasks.size()
			completed.emit()
