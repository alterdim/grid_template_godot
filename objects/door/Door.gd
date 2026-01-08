class_name Door extends InteractableTileObject

@export var locked : bool = false
@onready var open_sfx = preload("res://sfx/Explosions/Short/sfx_exp_short_hard1.wav")

func _ready():
	super()
	internal_name = "Door"

func interact(interacting : TileObject):
	if not locked:
		SoundManager.play_sound_at(open_sfx, global_position)
		Console.info("You open the door.")
		die(interacting)

func tick() -> void:
	pass
