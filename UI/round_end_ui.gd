extends CanvasLayer

signal upgrade
signal play_again



func _on_upgrade_button_button_down() -> void:
	upgrade.emit()


func _on_play_again_button_button_down() -> void:
	play_again.emit()
