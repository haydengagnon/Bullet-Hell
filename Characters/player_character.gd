class_name PlayerCharacter
extends CharacterBody2D

@export var health: int
@export var speed: int
var basic_shot_instance = preload("res://Resources/basic_shot.tscn")
var basic_shot_on_cd: bool = false
var shooting: bool = false
var fire_rate: float

signal you_died

func _ready() -> void:
	update_player_character_stats()
	$BasicShotCooldown.wait_time = fire_rate

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shoot"):
		shooting = true
	elif event.is_action_released("shoot"):
		shooting = false

func get_movement_input() -> void:
	var input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_direction * speed

func _physics_process(_delta: float) -> void:
	look_at(get_global_mouse_position())
	get_movement_input()
	move_and_slide()
	shooting_basic_shot()

func take_damage(damage):
	health -= damage
	if health <= 0:
		death()

func death():
	visible = false
	process_mode = Node.PROCESS_MODE_DISABLED
	you_died.emit()

func _on_basic_shot_cooldown_timeout() -> void:
	basic_shot_on_cd = false


func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("enemies"):
		take_damage(parent.damage)

func update_player_character_stats() -> void:
	health = PlayerData.player_health
	speed = PlayerData.player_speed
	fire_rate = PlayerData.fire_rate
	$BasicShotCooldown.wait_time = fire_rate
	
func shooting_basic_shot() -> void:
	if shooting:
		if basic_shot_on_cd == false:
			basic_shot_on_cd = true
			$BasicShotCooldown.start()
			if PlayerData.basic_shot_count == 1:
				GameData.total_basic_shots += 1
				GameData.total_shots += 1
				var shot = basic_shot_instance.instantiate()
				shot.position = position
				shot.look_at(shot.target)
				add_sibling(shot)
			elif PlayerData.basic_shot_count == 2:
				GameData.total_basic_shots += 2
				GameData.total_shots += 2
				var shot = basic_shot_instance.instantiate()
				var shot2 = basic_shot_instance.instantiate()
				shot.position = $BasicShotMarkerOne.global_position
				shot2.position = $BasicShotMarkerTwo.global_position
				add_sibling(shot)
				add_sibling(shot2)
