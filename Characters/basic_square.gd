extends Enemy

func _init() -> void:
	health = 1
	speed = 100
	reward = 1

func _physics_process(delta: float) -> void:
	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.has_method("bullet"):
		pass
