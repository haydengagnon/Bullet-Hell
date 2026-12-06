extends Bullet

func _init() -> void:
	speed = 250
	target = position
	on_cooldown = false
	damage = 1
	piercing = 1

func _ready() -> void:
	target = get_global_mouse_position()
	look_at(target)
	velocity = position.direction_to(target) * speed

func _physics_process(delta: float) -> void:
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("enemies"):
		parent.take_damage(damage)
