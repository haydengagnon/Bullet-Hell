class_name Enemy
extends CharacterBody2D

@onready var health
@onready var speed
@onready var reward
@onready var damage

func _ready() -> void:
	pass
	
func enemy_dead() -> void:
	if health <= 0:
		self.queue_free()
		
func take_damage(damage) -> void:
	health -= damage
	enemy_dead()

func enemy() -> void:
	pass
