extends CanvasLayer

@onready var inventory_ui = $InventoryUI
@export var player : Player 

func _ready():
	inventory_ui.visible = false
	inventory_ui.tile_object = player
	
func _input(event):
	if event.is_action_pressed("open_bag"):
		toggle_inventory()

func toggle_inventory():
	if inventory_ui.visible:
		inventory_ui.close()
	else:
		inventory_ui.redraw()
	inventory_ui.visible = !inventory_ui.visible
	#get_tree().paused = inventory_ui.visible
