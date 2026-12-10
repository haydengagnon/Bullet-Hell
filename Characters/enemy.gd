class_name Enemy
extends CharacterBody2D

@onready var health
@onready var speed
@onready var reward_currency
@onready var damage

signal health_depleted

func _ready() -> void:
	pass
	
func enemy_dead() -> void:
	GameData.currency += reward_currency
	GameData.total_enemy_deaths += 1
	self.queue_free()
		
func take_damage(damage) -> void:
	health -= damage
	if health <= 0:
		health_depleted.emit()

func enemy() -> void:
	pass
