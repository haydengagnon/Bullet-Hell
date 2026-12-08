extends CanvasLayer

signal start_game

func _on_start_button_button_down() -> void:
	var player_instance = load("res://Characters/player_character.tscn")
	var player = player_instance.instantiate()
	player.position = get_viewport().get_visible_rect().size / 2 
	add_sibling(player)
	start_game.emit()
	self.queue_free()


func _on_exit_button_button_down() -> void:
	get_tree().quit()


func _on_options_button_button_down() -> void:
	pass # Open options Menu


func _on_stats_button_button_down() -> void:
	pass # Open statistics
