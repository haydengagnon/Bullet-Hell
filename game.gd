extends Node2D

@export var basic_square_scene: PackedScene

func _init() -> void:
	pass

func _ready() -> void:
	pass

func spawn_basic_square() -> void:
	var basic_square_instance = preload("res://Characters/basic_square.tscn")
	var basic_square = basic_square_instance.instantiate()
	add_child(basic_square)


func _on_basic_square_timer_timeout() -> void:
	var mob = basic_square_scene.instantiate()
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	mob.position = mob_spawn_location.position
	var direction = mob_spawn_location.rotation + PI / 2
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)
	add_child(mob)


func _on_start_timer_timeout() -> void:
	$BasicSquareTimer.start()
