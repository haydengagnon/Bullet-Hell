class_name BasicShot
extends CharacterBody2D

var speed: int = 250
var target: Vector2 = position
var on_cooldown: bool = false
var damage: int = 1

func _physics_process(delta: float) -> void:
	move_and_slide()

func _ready() -> void:
	target = get_global_mouse_position()
	look_at(target)
	velocity = position.direction_to(target) * speed
