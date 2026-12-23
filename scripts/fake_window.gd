extends VBoxContainer
class_name FakeWindow

@onready var tabs:TabContainer = $Body/Tabs

func open(window:int) -> void:
	show()
	tabs.current_tab = window

func close() -> void:
	hide()
	tabs.current_tab = -1
