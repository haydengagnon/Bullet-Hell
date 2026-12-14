class_name Enemy
extends CharacterBody2D

@onready var health
@onready var speed
@onready var reward_currency
@onready var damage

signal health_depleted

func _ready() -> void:
	pass
	
func enemy_killed() -> void:
	GameData.currency += reward_currency
	GameData.total_enemy_deaths += 1
	self.queue_free()
		
func take_damage(damage_to_take: int) -> void:
	health -= damage_to_take
	if health <= 0:
		health_depleted.emit()

func enemy() -> void:
	pass

func enemy_out_of_bounds() -> void:
	GameData.total_enemy_deaths += 1
	print("out of bounds hoe")
	self.queue_free()
