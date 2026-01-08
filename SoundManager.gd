extends Node

func play_sound_at(played_sound : Resource, position : Vector2):
	var player = AudioStreamPlayer2D.new()
	player.stream = played_sound
	player.position = position
	add_child(player)
	player.play()
	player.finished.connect(func() : player.queue_free())
