class_name LevelGrid extends Node2D

@export var tilemap: TileMapLayer
@onready var coord_label : Control = $CoordLabel
@onready var coord_label_text : Label = $CoordLabel/Square/Label
@onready var tile_highlight : Sprite2D = $TileHighlight
var occupied := {}

func _ready() -> void:
	coord_label.scale = Vector2(0.3, 0.3)

func world_to_tile(p: Vector2) -> Vector2i:
	return tilemap.local_to_map(tilemap.to_local(p))

func tile_to_world(t: Vector2i) -> Vector2:
	return Vector2(t.x * 8.0, t.y * 8.0)

func is_busy(t: Vector2i) -> bool:
	return occupied.has(t)

func is_wall(tile : Vector2i) -> bool:
	var td := tilemap.get_cell_tile_data(tile)
	return bool(td.get_custom_data 	("wall"))
	
func are_adjacent(pos1: Vector2i, pos2: Vector2i) -> bool:
	var diff = (pos1 - pos2).abs()
	return diff.x + diff.y == 1

func is_correct_location(tile : Vector2i) -> bool:
	return (not is_wall(tile) and not is_busy(tile))

func is_interactable(tile : Vector2i) -> bool:
	return occupied.has(tile) and occupied.get(tile) is InteractableTileObject

func register_tile_object(tileObject : TileObject) -> Vector2i:
	var coordinates : Vector2i = world_to_tile(tileObject.global_position)
	occupied[coordinates] = tileObject
	print("Registered " + tileObject.name)
	return coordinates

func move_tile_object(tileObject : TileObject, oldPos : Vector2i, newPos : Vector2i) -> void:
	occupied.erase(oldPos)
	occupied[newPos] = tileObject

func remove_tile_object(tile : Vector2i) -> void:
	occupied.erase(tile)


func do_tick() -> void:
	var tickers: Array[TickerTileObject] = []
	for obj in occupied.values():
		if obj is TickerTileObject:
			tickers.append(obj)
	for ticker in tickers:
		ticker.tick()

func get_tile_object_from_grid(tile : Vector2i) -> TileObject:
	return occupied.get(tile)

func get_interactable_from_grid(tile : Vector2i) -> InteractableTileObject:
	return occupied.get(tile)

#TODO : returns a string for now. would like an enum or a type later.
func get_tile_type(tile : Vector2i) -> String:
	var cell_data = tilemap.get_cell_tile_data(tile)
	if cell_data:
		return cell_data.get_custom_data("type")
	else:
		return "void"

func _process(_delta):
	var mouse_pos = get_global_mouse_position()
	var tile_coord : Vector2i = world_to_tile(mouse_pos)
	
	coord_label.global_position = mouse_pos + Vector2(3, 3)  # Offset from cursor
	coord_label_text.text = str(tile_coord)
	coord_label_text.text += "\n" + get_tile_type(tile_coord)
	tile_highlight.global_position = tile_to_world(tile_coord)
	
	if is_busy(tile_coord):
		var tile_object = get_tile_object_from_grid(tile_coord)
		var extra_info = tile_object.get_mouseover_info()
		coord_label_text.text += "\n" + extra_info
	
