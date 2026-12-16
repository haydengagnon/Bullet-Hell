extends CanvasLayer

signal play_again

func _on_upgrade_button_button_down() -> void:
	var upgrade_ui = preload("res://UI/upgrade_tree_ui.tscn").instantiate()
	add_sibling(upgrade_ui)
	self.queue_free()

func _on_play_again_button_button_down() -> void:
	play_again.emit()
