# ConsoleUI.gd
extends PanelContainer

@onready var message_container = $MarginContainer/ScrollContainer/VBoxContainer
@onready var scroll_container = $MarginContainer/ScrollContainer

var text_font = preload("res://fonts/StepalangeShort.otf")

func _ready():
	Console.message_added.connect(_on_message_added)
	
	for entry in Console.messages:
		_add_message_label(entry.text, entry.color)

func _on_message_added(message: String, color: Color):
	_add_message_label(message, color)
	
	await get_tree().process_frame
	scroll_container.scroll_vertical = scroll_container.get_v_scroll_bar().max_value

func _add_message_label(text: String, color: Color):
	var label = Label.new()
	label.text = text
	label.add_theme_font_override("font", text_font)
	label.add_theme_color_override("font_color", color)
	
	label.add_theme_font_size_override("font_size", 8)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message_container.add_child(label)
	
	if message_container.get_child_count() > 50:
		message_container.get_child(0).queue_free()
