extends Node

# Track current game data
const base_square_spawns = 10
var currency: int
var basic_square_spawns: int
var basic_square_max_spawns: int
var total_enemy_deaths: int
var max_deaths: int = basic_square_max_spawns

# Booleans

# Track fun stats
var total_basic_shots: int
var total_shots: int
var basic_square_kills: int
var total_enemy_kills: int

# Upgrades
var basic_square_spawn_upgrade: int
var basic_square_reward_upgrade: int
var shot_speed_upgrade_one: int
var shot_count_upgrade_one: int
var player_speed_upgrade_one: int
var fire_rate_upgrade_one: int

func _init() -> void:
	currency = 0
	basic_square_spawn_upgrade = 0
	basic_square_reward_upgrade = 0
	shot_speed_upgrade_one = 0
	shot_count_upgrade_one = 0
	player_speed_upgrade_one = 0
	fire_rate_upgrade_one = 0

# Functions
func update_stats() -> void:
	basic_square_max_spawns = base_square_spawns + (basic_square_spawn_upgrade * 2)
	max_deaths = basic_square_max_spawns
