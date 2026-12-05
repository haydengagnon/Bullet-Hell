extends Bullet

func _init() -> void:
	speed = 250
	target = position
	on_cooldown = false
	damage = 1
	piercing = 0

func _ready() -> void:
	target = get_global_mouse_position()
	look_at(target)
	velocity = position.direction_to(target) * speed

func _physics_process(delta: float) -> void:
	move_and_slide()

func bullet() -> void:
	pass
