extends Node

# Track current game data
var currency: int = 0
var basic_square_spawns: int
var basic_square_max_spawns: int = 10
var basic_square_kills: int
var total_enemy_deaths: int
var max_deaths: int = basic_square_max_spawns

# Booleans
var round_over: bool

# Track user stats

# Upgrades
var basic_square_spawn_upgrade: int
var basic_square_reward_upgrade: int
var shot_speed_upgrade_one: int
var perfect_clear_bonus_upgrade_one: int
var shot_count_upgrade_one: int

# Functions
func update_stats() -> void:
	basic_square_max_spawns = basic_square_max_spawns + (basic_square_spawn_upgrade * 2)
