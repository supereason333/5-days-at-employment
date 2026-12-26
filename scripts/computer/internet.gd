extends Control

@export var site_lib:Dictionary[StringName, PackedScene]

@onready var body:Control = %Body

var loaded_page:Control
var code:int

func _ready() -> void:
	load_page(&"home")

	for btn in %Bookmarks.get_children():
		if btn is Button:
			btn.pressed.connect(load_page.bind(btn.text))

func load_page(page: StringName) -> void:
	var p:PackedScene = site_lib.get(page)
	if !p:
		load_page(&"page_not_found")
		return
	code = randi()
	var self_code = code
	if loaded_page:
		loaded_page.queue_free()
	await get_tree().create_timer(randf_range(0.6, 1.2)).timeout
	if code != self_code: return
	loaded_page = p.instantiate()
	body.add_child(loaded_page)
