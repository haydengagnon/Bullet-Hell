extends CanvasLayer

signal play_again
signal upgrade

func _on_upgrade_button_button_down() -> void:
	upgrade.emit()
	self.queue_free()

func _on_play_again_button_button_down() -> void:
	play_again.emit()
	self.queue_free()
