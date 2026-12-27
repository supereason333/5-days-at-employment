extends Control

const VERIFICATION_PAGE:PackedScene = preload("uid://nqmalmg72nex")

@export var site_lib:Dictionary[StringName, PackedScene]

@onready var body:Control = %Body
@onready var url_edit:LineEdit = %LineEdit

var loaded_page:Control
var code:int

func _ready() -> void:
	load_page(&"home")

	for btn in %Bookmarks.get_children():
		if btn is Button:
			btn.pressed.connect(bookmark.bind(btn.text))

func bookmark(page: StringName) -> void:
	url_edit.text = page
	load_page(page)

func load_page(page: StringName) -> void:
	page = page.strip_edges()
	var p:PackedScene = site_lib.get(page)
	if !p:
		check_task_pages(page)
		return

	load_page_node(p.instantiate())

func check_task_pages(page: StringName) -> void:
	for task in GameRunner.tasks:
		if task is VerificationTask:
			if page == task.site:
				var p:Control = VERIFICATION_PAGE.instantiate()
				p.url = page
				p.code = task.code
				load_page_node(p)
				return

	load_page(&"page_not_found")

func load_page_node(p: Control) -> void:
	code = randi()
	var self_code = code
	if loaded_page:
		loaded_page.queue_free()
	await get_tree().create_timer(randf_range(0.6, 1.2)).timeout
	if code != self_code: return
	loaded_page = p
	body.add_child(loaded_page)

func _on_search_pressed() -> void:
	url_edit.text = url_edit.text.strip_edges()
	load_page(url_edit.text)

func _on_line_edit_text_submitted(new_text: String) -> void:
	new_text = new_text.strip_edges()
	url_edit.text = new_text
	load_page(new_text)
