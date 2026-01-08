extends Label

func _ready():
	z_index = 100
	
func show_damage(amount: int, pos: Vector2):
	text = str(amount)
	global_position = pos + Vector2(0, -16)
	
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "global_position:y", global_position.y - 20, 0.6)
	tween.tween_property(self, "modulate:a", 0.0, 0.6).set_delay(0.2)
	tween.tween_callback(queue_free)
