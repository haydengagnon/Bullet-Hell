extends CanvasLayer

signal start_game

func _on_start_button_button_down() -> void:
	start_game.emit()
	self.queue_free()


func _on_exit_button_button_down() -> void:
	get_tree().quit()


func _on_options_button_button_down() -> void:
	pass # Open options Menu


func _on_stats_button_button_down() -> void:
	pass # Open statistics
