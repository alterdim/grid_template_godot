# Inventory.gd
extends Node
class_name Inventory

var items: Array[ItemData] = []
var max_slots : int

signal inventory_changed

func _init(inv_size : int) -> void:
	max_slots = inv_size

func add_item(item: ItemData) -> bool:
	# Check for existing stack
	for i in range(items.size()):
		if items[i] == item:
			# Stack logic if needed
			return true
	
	if items.size() >= max_slots:
		return false
	
	items.append(item)
	inventory_changed.emit()
	return true

func remove_item(item: ItemData) -> bool:
	var index = items.find(item)
	if index != -1:
		items.remove_at(index)
		return true
	return false

func has_item(item: ItemData) -> bool:
	return items.has(item)

func get_item_count(item: ItemData) -> int:
	return items.count(item)
