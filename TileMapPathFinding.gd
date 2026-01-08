extends TileMapLayer

var astar = AStarGrid2D.new()
var map_rect = Rect2i()

func _ready() -> void:
	var used_rect = get_used_rect()
	map_rect = used_rect
	var tile_size = get_tile_set().tile_size
	
	astar.region = map_rect
	astar.cell_size = tile_size
	astar.default_compute_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	astar.default_estimate_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	astar.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar.update()
	
	# Iterate through all tiles in the actual used rectangle
	for x in range(map_rect.position.x, map_rect.end.x):
		for y in range(map_rect.position.y, map_rect.end.y):
			var coords = Vector2i(x, y)
			var tile_data = get_cell_tile_data(coords)
			if tile_data and tile_data.get_custom_data("type") == "wall":
				astar.set_point_solid(coords)
	
	pass

func is_point_walkable(point : Vector2i) -> bool:
	if map_rect.has_point(point) and not astar.is_point_solid(point):
		return true
	return false
