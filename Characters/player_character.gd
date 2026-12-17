class_name PlayerCharacter
extends CharacterBody2D

@export var health: int = PlayerData.player_health
@export var speed: int = PlayerData.player_speed
var basic_shot_instance = preload("res://Resources/basic_shot.tscn")
var basic_shot_on_cd: bool = false
var shooting: bool = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shoot"):
		shooting = true
	elif event.is_action_released("shoot"):
		shooting = false

func get_movement_input() -> void:
	var input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_direction * speed

func _physics_process(_delta: float) -> void:
	get_movement_input()
	move_and_slide()
	if shooting:
		if basic_shot_on_cd == false:
			basic_shot_on_cd = true
			$BasicShotCooldown.start()
			var shot = basic_shot_instance.instantiate()
			shot.position = position
			add_sibling(shot)

func take_damage(damage):
	health -= damage
	if health <= 0:
		death()

func death():
	self.queue_free()

func _on_basic_shot_cooldown_timeout() -> void:
	basic_shot_on_cd = false


func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("enemies"):
		take_damage(parent.damage)
