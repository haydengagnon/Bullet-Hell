extends CanvasLayer


func _on_start_button_button_down() -> void:
	var player_instance = load("res://Characters/player_character.tscn")
	var player = player_instance.instantiate()
	player.position = get_viewport().get_visible_rect().size / 2 
	add_sibling(player)
	# Start new game
	self.queue_free()
