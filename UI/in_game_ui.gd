extends CanvasLayer

func update_currency() -> void:
	$Label.text = str(GameData.currency)
