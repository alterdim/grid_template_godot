# InventoryUI.gd
extends PanelContainer

@onready var equipment_slots = {
	"head": $MarginContainer/HBoxContainer/EquipmentPanel/Head,
	"torso": $MarginContainer/HBoxContainer/EquipmentPanel/Torso,
	"legs": $MarginContainer/HBoxContainer/EquipmentPanel/Legs,
	"boots": $MarginContainer/HBoxContainer/EquipmentPanel/Boots,
	"hand_left": $MarginContainer/HBoxContainer/EquipmentPanel/HandL,
	"hand_right": $MarginContainer/HBoxContainer/EquipmentPanel/HandR
}

@onready var inventory_grid = $MarginContainer/HBoxContainer/InventoryPanel/GridContainer

var player_inventory: Inventory

func _ready():
	visible = false
	inventory_grid.columns = 5
	
func initialize(inventory: Inventory):
	player_inventory = inventory
	player_inventory.inventory_changed.connect(_refresh_inventory)
	player_inventory.equipment_changed.connect(_refresh_equipment)
	_refresh_inventory()
	_refresh_equipment()

func _input(event):
	if event.is_action_pressed("ui_cancel"):  # ESC key
		visible = !visible

func _refresh_inventory():
	# Clear existing slots
	for child in inventory_grid.get_children():
		child.queue_free()
	
	# Create slots for items
	for item in player_inventory.items:
		var slot = InventorySlot.new()
		inventory_grid.add_child(slot)
		slot.set_item(item)
	
	# Fill empty slots
	var empty_slots = player_inventory.max_slots - player_inventory.items.size()
	for i in range(empty_slots):
		var slot = InventorySlot.new()
		inventory_grid.add_child(slot)

func _refresh_equipment():
	for slot_name in equipment_slots:
		var slot = equipment_slots[slot_name]
		slot.set_item(player_inventory.equipped[slot_name])

func equip_item(item: ItemData):
	var slot = player_inventory._get_slot_for_item(item)
	if slot:
		player_inventory.equip_item(item, slot)

func unequip_slot(slot_name: String):
	player_inventory.unequip_item(slot_name)
