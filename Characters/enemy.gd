class_name Enemy
extends CharacterBody2D

@onready var health
@onready var speed
@onready var reward

func take_damage(damage) -> void:
	health -= damage
	if health <= 0:
		self.queue_free()

func enemy() -> void:
	pass
