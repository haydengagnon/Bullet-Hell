extends Node2D

@export var basic_square_scene: PackedScene
@export var round_end_ui_scene: PackedScene

func _init() -> void:
	pass

func _ready() -> void:
	pass

func _on_basic_square_timer_timeout() -> void:
	var mob = basic_square_scene.instantiate()
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	mob.position = mob_spawn_location.position
	if mob_spawn_location.position.x <= 1:
		mob.velocity = Vector2(mob.speed + randf_range(-10, 10), 0)
	elif mob_spawn_location.position.x >= get_viewport().get_visible_rect().size.x - 1:
		mob.velocity = Vector2(-mob.speed + randf_range(-10, 10), 0)
	elif mob_spawn_location.position.y <= 1:
		mob.velocity = Vector2(0, mob.speed + randf_range(-10, 10))
	elif mob_spawn_location.position.y >= get_viewport().get_visible_rect().size.y - 1:
		mob.velocity = Vector2(0, -mob.speed + randf_range(-10, 10))
	add_child(mob)
	GameData.basic_square_spawns += 1
	if GameData.basic_square_spawns >= GameData.basic_square_max_spawns:
		$BasicSquareTimer.stop()


func _on_start_timer_timeout() -> void:
	$BasicSquareTimer.start()


func _on_main_menu_start_game() -> void:
	$StartTimer.start()


func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("enemies"):
		GameData.basic_square_deaths += 1
		GameData.total_enemy_deaths += 1
		parent.queue_free()
		if GameData.total_enemy_deaths >= GameData.max_deaths:
			var round_end_ui = round_end_ui_scene.instantiate()
			add_child(round_end_ui)
	if parent.is_in_group("bullets"):
		parent.queue_free()
