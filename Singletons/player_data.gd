extends Node

# Shot stats
var basic_shot_damage: int = 1
var basic_shot_speed: int = 250
var basic_shot_piercing: int = 1
var basic_shot_count: int = 1

# Player stats
var player_speed: int = 100
var player_health: int = 1

func update_player_stats() -> void:
	basic_shot_speed = basic_shot_speed + (GameData.shot_speed_upgrade_one * 25)
	basic_shot_damage = basic_shot_damage
	basic_shot_piercing = basic_shot_piercing
	basic_shot_count = basic_shot_count + GameData.shot_count_upgrade_one
	player_speed = player_speed
	player_health = player_health
