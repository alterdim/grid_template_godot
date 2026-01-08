class_name ItemData extends Resource

@export var internal_name : String = ""
@export var description : String = ""
@export var sprite : Texture2D
@export var item_type: ItemType = ItemType.MISC
@export var weight : float = 1.0

enum ItemType {
	CONSUMABLE,
	HEAD,
	TORSO,
	LEGS,
	BOOTS,
	HAND,
	MISC
}
