extends Enemy

func _init() -> void:
	health = 1
	speed = 150
	reward_currency = 1 + (GameData.basic_square_reward_upgrade)
	damage = 1
	
func _ready() -> void:
	pass

func _physics_process(_delta: float) -> void:
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("bullets"):
		if targetable:
			parent.reduce_piercing()
		take_damage(parent.damage)

func _on_health_depleted() -> void:
	GameData.basic_square_kills += 1
