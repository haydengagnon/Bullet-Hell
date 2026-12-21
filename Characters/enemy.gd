class_name Enemy
extends CharacterBody2D

@onready var health
@onready var speed
@onready var reward_currency
@onready var damage
var targetable = true

signal health_depleted
signal end_round

func _ready() -> void:
	pass
	
func enemy_killed() -> void:
	GameData.currency += reward_currency
	GameData.total_enemy_deaths += 1
	GameData.total_enemy_kills += 1
	if GameData.total_enemy_deaths >= GameData.max_deaths:
		end_round.emit()
	self.queue_free()
		
func take_damage(damage_to_take: int) -> void:
	if targetable:
		health -= damage_to_take
		if health <= 0:
			targetable = false
			enemy_killed()
			health_depleted.emit()

func enemy() -> void:
	pass

func enemy_out_of_bounds() -> void:
	GameData.total_enemy_deaths += 1
	self.queue_free()
