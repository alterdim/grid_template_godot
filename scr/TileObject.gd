class_name TileObject extends Node2D

@export var internal_name : String = "UNNAMED TILE ENTITY"
@export var max_hp : int
@export var level_grid : LevelGrid
@export var gold: int
@export var inventory_size : int = 5

#SETUP
@onready var hp : int = max_hp
@onready var inventory : Inventory = Inventory.new(inventory_size)

# VISUALS
const VISUAL_REST := Vector2(4, 4)
var _atk_tween: Tween

var debug_console : DEBUGCONSOLE 

signal position_changed(newPos : Vector2i)

var grid_position : Vector2i

func _ready():
	grid_position = level_grid.world_to_tile(global_position)
	print(grid_position)
	level_grid.register_tile_object(self)

func can_move_on_grid(dir : Vector2i) -> bool:
	return level_grid.is_correct_location(grid_position + dir)

func can_interact_on_grid(dir : Vector2i) -> bool:
	return level_grid.is_interactable(grid_position + dir)

func can_attack_grid(dir : Vector2i) -> bool:
	return level_grid.is_busy(grid_position + dir)

func get_attacked_tileobject_from_dir(dir : Vector2i) -> TileObject:
	return level_grid.get_tile_object_from_grid(grid_position + dir)

func get_interacted_tileobject_from_dir(dir : Vector2i) -> InteractableTileObject:
	return level_grid.get_interactable_from_grid(grid_position + dir)
	
func move_on_grid(dir : Vector2i):
	if (can_move_on_grid(dir)):
		level_grid.move_tile_object(self, grid_position, grid_position+dir)
		grid_position = grid_position+dir
		global_position = level_grid.tile_to_world(grid_position)
		position_changed.emit(grid_position)
		movementBounce()

func hurt(attacker : TileObject, amount : int):
	hp -= amount
	if hp <= 0:
		die(attacker)

func heal(amount : int):
	hp += amount
	if hp >= max_hp:
		hp = max_hp
	
func die(attacker : TileObject):
	level_grid.remove_tile_object(grid_position)
	attacker.gain_gold(gold)
	print("dying, giving " + str(gold) + " gold to " + attacker.internal_name)
	if debug_console:
		print("untracked")
		debug_console.untrack(self)
	queue_free()

# Die without giving gold and dropping items. Useful for removing internal objects, etc.
func disappear():
	level_grid.remove_tile_object(grid_position)
	if debug_console:
		print("untracked")
		debug_console.untrack(self)
	queue_free()

func get_mouseover_info() -> String:
	return internal_name

func movementBounce() -> void:
	var t : Tween = create_tween()
	$Visual.scale = Vector2(1, 1)
	t.tween_property($Visual, "scale", Vector2(1.15, 0.85), 0.06).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	t.tween_property($Visual, "scale", Vector2(0.95, 1.05), 0.06).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	t.tween_property($Visual, "scale", Vector2(1.0, 1.0), 0.08).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	

func attackBounce(dir: Vector2i) -> void:
	if _atk_tween and _atk_tween.is_valid():
		_atk_tween.kill()
	var rest := VISUAL_REST
	var lunge := rest + Vector2(dir) * 8
	$Visual.position = rest
	_atk_tween = create_tween()
	_atk_tween.set_trans(Tween.TRANS_QUAD)
	_atk_tween.tween_property($Visual, "position", lunge, 0.06).set_ease(Tween.EASE_OUT)
	_atk_tween.tween_property($Visual, "position", rest, 0.10).set_ease(Tween.EASE_IN)
	
func gain_gold(amount : int) -> void:
	gold += amount

func pick_up(item : Item) -> void:
	inventory.add_item(item.item_data)
