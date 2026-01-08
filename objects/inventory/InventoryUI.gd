class_name InventoryUI extends Control

@onready var tile_object : TileObject

var item_slot_scene = preload("res://objects/inventory/ItemSlotUI.tscn")

func _ready() -> void:
	if tile_object:
		if tile_object.inventory:
			redraw()

func redraw() -> void:
	var item_slot : ItemSlotUI
	if tile_object.inventory:
		for item in tile_object.inventory.items:
			item_slot = item_slot_scene.instantiate()
			item_slot.set_item(item)
			$PanelContainer/GridContainer.add_child(item_slot)

func close():
	for child in $PanelContainer/GridContainer.get_children():
		child.queue_free()
