extends ColorRect

var url:StringName
var code:StringName

func _ready() -> void:
	$Label.text = "Your verification code is: %s" % code
