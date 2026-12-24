extends VBoxContainer
class_name FakeWindow

@onready var tabs:TabContainer = $Tabs
@onready var window_name:Label = $TopBar/Label

func open(window:int) -> void:
	show()
	tabs.current_tab = window
	window_name.text = tabs.get_children()[window].name

func close() -> void:
	hide()
	tabs.current_tab = -1
