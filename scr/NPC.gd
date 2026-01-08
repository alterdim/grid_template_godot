class_name NPC extends InteractableTileObject

@export var dialogue : Array[String]

var current_dialogue_pos = 0

func interact(_interacting : TileObject):
	Console.dialogue(internal_name, dialogue[current_dialogue_pos])
	current_dialogue_pos += 1
	if (current_dialogue_pos >= len(dialogue)):
		current_dialogue_pos = 0

func tick():
	pass
