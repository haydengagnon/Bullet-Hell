extends CharacterBody2D

@export var speed = 100

func _on_area_2d_area_entered(area: Area2D) -> void:
	pass # Replace with function body.

func get_input() -> void:
	var input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_direction * speed

func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()
