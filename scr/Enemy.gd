class_name BaseEnemy extends TickerTileObject

@onready var tilemap = $"../TileMapLayer"
@onready var player = $"../Player"

@export var damage : int = 1
@export var level : int = 1

var current_path : Array[Vector2i]

func _ready():
	super()
	internal_name = "Enemy"

func tick() -> void:
	if level_grid.are_adjacent(player.grid_position, self.grid_position):
		player.hurt(self, damage)
		attackBounce(player.grid_position - self.grid_position)
	else:
		var player_tile_position = player.grid_position
		
		if tilemap.is_point_walkable(player_tile_position):
			current_path = tilemap.astar.get_id_path(
				grid_position,
				player_tile_position
			).slice(1)
			
			if current_path.size() > 0:
				var next_tile = current_path.front()
				var movement_vector = next_tile - grid_position
				
				if next_tile != player.grid_position:
					move_on_grid(movement_vector)

func get_mouseover_info() -> String:
	var a = super()
	a += ("HP : " + str(hp) + " / " + str(max_hp))
	return a
