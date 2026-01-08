class_name DEBUGCONSOLE extends Window

@export var tracked_items : Array[TileObject]

func update_positions():
	var text = ""
	var info_array : Array[String] = []
	for i in tracked_items:
		text += i.name + ":\n"
		info_array = i.get_debug_info()
		for info in info_array:
			text += info
	$PlayerPosition.text = text

func track(tile_object : TileObject):
	if tile_object not in tracked_items:
		tracked_items.append(tile_object)
		update_positions()
		tile_object.debug_console = self

func untrack(tile_object : TileObject):
	tracked_items.erase(tile_object)
