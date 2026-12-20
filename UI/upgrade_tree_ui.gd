extends CanvasLayer

@onready var camera = $UpgradeCamera
var position_before_drag_event: Vector2
var position_before_drag_camera: Vector2
var dragging: bool

signal play_again
signal exit_to_menu

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pan_camera"):
		position_before_drag_event = event.global_position
		position_before_drag_camera = $UpgradeCamera.global_position
		dragging = true
	elif event.is_action_released("pan_camera"):
		dragging = false
	if dragging and event is InputEventMouseMotion:
		camera.global_position = position_before_drag_camera + (position_before_drag_event - event.global_position)
	if camera.global_position.x < (get_viewport().get_visible_rect().size.x / 2) / camera.zoom.x:
		camera.global_position.x = (get_viewport().get_visible_rect().size.x / 2) / camera.zoom.x
	if camera.global_position.x > get_viewport().get_visible_rect().size.x - ((get_viewport().get_visible_rect().size.x / 2) / camera.zoom.x):
		camera.global_position.x = get_viewport().get_visible_rect().size.x - ((get_viewport().get_visible_rect().size.x / 2) / camera.zoom.x)
	if camera.global_position.y < (get_viewport().get_visible_rect().size.y / 2) / camera.zoom.y:
		camera.global_position.y = (get_viewport().get_visible_rect().size.y / 2) / camera.zoom.y
	if camera.global_position.y > get_viewport().get_visible_rect().size.y - ((get_viewport().get_visible_rect().size.y / 2) / camera.zoom.y):
		camera.global_position.y = get_viewport().get_visible_rect().size.y - ((get_viewport().get_visible_rect().size.y / 2) / camera.zoom.y)

# Menu button signals
func _on_play_again_button_button_down() -> void:
	play_again.emit()
	self.queue_free()

func _on_exit_game_button_button_down() -> void:
	exit_to_menu.emit()
	self.queue_free()

# Shot speed button one signals
func _on_shot_speed_one_button_down() -> void:
	if GameData.shot_speed_upgrade_one < 5:
		var cost = 4 * ((GameData.basic_square_spawn_upgrade + 1)^2)
		if GameData.currency >= cost:
			GameData.currency -= cost
			GameData.basic_square_spawn_upgrade += 1
			GameData.update_stats()

func _on_shot_speed_one_mouse_entered() -> void:
	$CenterContainer/GridContainer/ShotSpeedOne/Label.visible = true
	
func _on_shot_speed_one_mouse_exited() -> void:
	$CenterContainer/GridContainer/ShotSpeedOne/Label.visible = false
	
# Basic square spawn button one signals
func _on_basic_square_spawn_one_button_down() -> void:
	if GameData.basic_square_spawn_upgrade < 10:
		var cost = 3 * ((GameData.basic_square_spawn_upgrade + 1)^2)
		if GameData.currency >= cost:
			GameData.currency -= cost
			GameData.basic_square_spawn_upgrade += 1
			GameData.update_stats()
			PlayerData.update_stats()

func _on_basic_square_spawn_one_mouse_entered() -> void:
	$CenterContainer/GridContainer/BasicSquareSpawnOne/Label.visible = true

func _on_basic_square_spawn_one_mouse_exited() -> void:
	$CenterContainer/GridContainer/BasicSquareSpawnOne/Label.visible = false

# Basic square reward button one signals
func _on_basic_square_reward_one_button_down() -> void:
	if GameData.basic_square_reward_upgrade < 10:
		GameData.basic_square_reward_upgrade += 1

func _on_basic_square_reward_one_mouse_entered() -> void:
	pass # Replace with function body.

func _on_basic_square_reward_one_mouse_exited() -> void:
	pass # Replace with function body.

# Shot count upgrade one signals
func _on_shot_count_one_button_down() -> void:
	if GameData.shot_count_upgrade_one < 1:
		GameData.shot_count_upgrade_one += 1

func _on_shot_count_one_mouse_entered() -> void:
	pass # Replace with function body.

func _on_shot_count_one_mouse_exited() -> void:
	pass # Replace with function body.
