# Console.gd (autoload singleton)
extends Node

signal message_added(message: String, color: Color)

var messages: Array[Dictionary] = []
var max_messages: int = 100

func log_msg(message: String, color: Color = Color.WHITE):
	var entry = {
		"text": message,
		"color": color,
		"timestamp": Time.get_ticks_msec()
	}
	
	messages.append(entry)
	
	# Limit message history
	if messages.size() > max_messages:
		messages.pop_front()
	
	message_added.emit(message, color)
	print(message)  # Also print to Godot console for debugging

# Convenience methods for different message types
func info(message: String):
	log_msg(message, Color.WHITE)

func warning(message: String):
	log_msg(message, Color.YELLOW)

func error(message: String):
	log_msg(message, Color.RED)

func combat(message: String):
	log_msg(message, Color.ORANGE_RED)

func dialogue(speaker: String, message: String):
	log_msg(speaker + ": " + message, Color.LIGHT_BLUE)

func system(message: String):
	log_msg(message, Color.GRAY)
