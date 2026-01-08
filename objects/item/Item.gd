extends InteractableTileObject
class_name Item

@export var item_data: ItemData

var pickup_sound = preload("res://sfx/General Sounds/Interactions/sfx_sounds_interaction1.wav")

func _ready():
	super._ready()
	if item_data and item_data.sprite:
		$Visual.texture = item_data.sprite
	internal_name = item_data.internal_name

func interact(interactor: TileObject):
	SoundManager.play_sound_at(pickup_sound, global_position)
	Console.info("You pick up a " + item_data.internal_name + ".")
	interactor.pick_up(self)
	disappear()

func tick():
	pass
