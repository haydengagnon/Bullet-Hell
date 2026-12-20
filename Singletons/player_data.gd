extends Node

# Shot stats
var basic_shot_damage: int = 1
var basic_shot_speed: int = 250
var basic_shot_piercing: int = 1

# Player stats
var player_speed: int = 100
var player_health: int = 1

func update_player_stats() -> void:
	basic_shot_speed = basic_shot_speed + (GameData.shot_speed_upgrade_one * 25)
