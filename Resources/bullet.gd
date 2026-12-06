class_name Bullet
extends CharacterBody2D

var speed: int
var target: Vector2
var on_cooldown: bool
var damage: int
var piercing: int

func bullet() -> void:
	pass

func reduce_piercing() -> void:
	piercing -= 1
	if piercing <= 0:
		self.queue_free()
