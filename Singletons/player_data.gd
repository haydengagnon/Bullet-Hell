extends Node

# Shot stats
const basic_shot_base_damage: int = 1
const basic_shot_base_speed: int = 500
const basic_shot_base_piercing: int = 1
const basic_shot_base_count: int = 1
var basic_shot_damage: int
var basic_shot_speed: int
var basic_shot_piercing: int
var basic_shot_count: int

# Player stats
const player_base_speed: int = 200
const player_base_health: int = 1
const base_fire_rate: float = 1.0
var player_speed: int
var player_health: int
var fire_rate: float

func _init() -> void:
	update_player_stats()

func update_player_stats() -> void:
	basic_shot_speed = basic_shot_base_speed + (GameData.shot_speed_upgrade_one * 35)
	basic_shot_damage = basic_shot_base_damage
	basic_shot_piercing = basic_shot_base_piercing
	basic_shot_count = basic_shot_base_count + GameData.shot_count_upgrade_one
	player_speed = player_base_speed + (GameData.player_speed_upgrade_one * 20)
	player_health = player_base_health
	fire_rate = base_fire_rate - (GameData.fire_rate_upgrade_one * .04)
