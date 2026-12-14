extends Node2D

@export var basic_square_scene: PackedScene
var player: PlayerCharacter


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
	var player_instance = load("res://Characters/player_character.tscn")
	player = player_instance.instantiate()
	player.position = get_viewport().get_visible_rect().size / 2 
	add_child(player)
	$StartTimer.start()


func _on_area_2d_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent.is_in_group("enemies"):
		parent.enemy_out_of_bounds()
		if GameData.total_enemy_deaths >= GameData.max_deaths:
			var round_end_ui = preload("res://UI/round_end_ui.tscn").instantiate()
			round_end_ui.upgrade.connect(upgrade_button_selected)
			round_end_ui.play_again.connect(play_again_button_selected)
			add_child(round_end_ui)
			player.visible = false
			player.process_mode = Node.PROCESS_MODE_DISABLED
	if parent.is_in_group("bullets"):
		parent.queue_free()

func upgrade_button_selected() -> void:
	var upgrade_ui = preload("res://UI/upgrade_tree_ui.tscn").instantiate()
	add_child(upgrade_ui)

func play_again_button_selected() -> void:
	print("run it back!")
