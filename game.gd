extends Node2D

@export var basic_square_scene: PackedScene
var player: PlayerCharacter
var info_ui: CanvasLayer

func _init() -> void:
	pass

func _ready() -> void:
	pass

func _on_basic_square_timer_timeout() -> void:
	var mob = basic_square_scene.instantiate()
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	mob.position = mob_spawn_location.position
	mob.health_depleted.connect(info_ui.update_currency)
	mob.end_round.connect(end_current_round)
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
	GameData.update_stats()
	info_ui = load("res://UI/in_game_ui.tscn").instantiate()
	add_child(info_ui)
	info_ui.update_currency()
	var player_instance = load("res://Characters/player_character.tscn")
	player = player_instance.instantiate()
	player.you_died.connect(player_died)
	player.position = get_viewport().get_visible_rect().size / 2 
	add_child(player)
	$StartTimer.start()

func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("enemies"):
		parent.enemy_out_of_bounds()
		if GameData.total_enemy_deaths >= GameData.max_deaths:
			end_current_round()
	if parent.is_in_group("bullets"):
		parent.queue_free()

func play_again_button_selected() -> void:
	GameData.total_enemy_deaths = 0
	GameData.basic_square_spawns = 0
	player.visible = true
	player.process_mode = Node.PROCESS_MODE_INHERIT
	player.position = get_viewport().get_visible_rect().size / 2
	$StartTimer.start()
	

func end_current_round() -> void:
	var round_end_ui = load("res://UI/round_end_ui.tscn").instantiate()
	round_end_ui.upgrade.connect(open_upgrade_tree)
	round_end_ui.play_again.connect(play_again_button_selected)
	add_child(round_end_ui)
	player.visible = false
	player.process_mode = Node.PROCESS_MODE_DISABLED

func open_upgrade_tree() -> void:
	var upgrade_ui = load("res://UI/upgrade_tree_ui.tscn").instantiate()
	upgrade_ui.play_again.connect(play_again_button_selected)
	upgrade_ui.exit_to_menu.connect(exit_to_menu_from_upgrade_tree)
	upgrade_ui.update_ui.connect(info_ui.update_currency)
	upgrade_ui.update_ui.connect(player.update_player_character_stats)
	add_child(upgrade_ui)

func exit_to_menu_from_upgrade_tree() -> void:
	var main_menu_ui = load("res://UI/main_menu.tscn").instantiate()
	add_child(main_menu_ui)

func player_died() -> void:
	var round_end_ui = load("res://UI/round_end_ui.tscn").instantiate()
	round_end_ui.upgrade.connect(open_upgrade_tree)
	round_end_ui.play_again.connect(play_again_button_selected)
	add_child(round_end_ui)
