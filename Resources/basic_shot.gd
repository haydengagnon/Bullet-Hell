extends Bullet

func _init() -> void:
	speed = PlayerData.basic_shot_speed
	on_cooldown = false
	damage = PlayerData.basic_shot_damage
	piercing = PlayerData.basic_shot_piercing

func _ready() -> void:
	target = get_global_mouse_position()
	look_at(target)
	velocity = position.direction_to(target) * speed

func _physics_process(_delta: float) -> void:
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("enemies"):
		reduce_piercing()
