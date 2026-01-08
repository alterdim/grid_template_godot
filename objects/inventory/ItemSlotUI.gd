class_name ItemSlotUI extends Control

var item_data : ItemData

func set_item(item : ItemData):
	item_data = item
	if item_data:
		$ItemSprite.texture = item_data.sprite
	
