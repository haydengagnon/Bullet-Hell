extends CanvasLayer

@onready var camera = $UpgradeCamera
@export var min_zoom := 1.0
@export var max_zoom := 4.0
@export var zoom_factor := 0.2
@export var zoom_duration := 0.2
var zoom_level: float = 2
var position_before_drag_event: Vector2
var position_before_drag_camera: Vector2
var dragging: bool
var shot_speed_one_maxed: bool = false
var square_spawn_one_maxed: bool = false
var square_reward_one_maxed: bool = false
var shot_count_one_maxed: bool = false
var player_speed_one_maxed: bool = false
var fire_rate_one_maxed: bool = false 

signal play_again
signal exit_to_menu
signal update_ui

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pan_camera"):
		position_before_drag_event = event.global_position
		position_before_drag_camera = $UpgradeCamera.global_position
		dragging = true
	elif event.is_action_released("pan_camera"):
		dragging = false
	if dragging and event is InputEventMouseMotion:
		camera.global_position = position_before_drag_camera + ((position_before_drag_event - event.global_position) / 2)
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			set_zoom_level(zoom_level + (zoom_factor * 0.5))
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			set_zoom_level(zoom_level - (zoom_factor * 0.5))
	if camera.global_position.x < (get_viewport().get_visible_rect().size.x / 2) / camera.zoom.x:
		camera.global_position.x = (get_viewport().get_visible_rect().size.x / 2) / camera.zoom.x
	if camera.global_position.x > get_viewport().get_visible_rect().size.x - ((get_viewport().get_visible_rect().size.x / 2) / camera.zoom.x):
		camera.global_position.x = get_viewport().get_visible_rect().size.x - ((get_viewport().get_visible_rect().size.x / 2) / camera.zoom.x)
	if camera.global_position.y < (get_viewport().get_visible_rect().size.y / 2) / camera.zoom.y:
		camera.global_position.y = (get_viewport().get_visible_rect().size.y / 2) / camera.zoom.y
	if camera.global_position.y > get_viewport().get_visible_rect().size.y - ((get_viewport().get_visible_rect().size.y / 2) / camera.zoom.y):
		camera.global_position.y = get_viewport().get_visible_rect().size.y - ((get_viewport().get_visible_rect().size.y / 2) / camera.zoom.y)

func set_zoom_level(level: float, mouse_world_position = camera.get_global_mouse_position()) -> void:
	var old_zoom_level = zoom_level
	zoom_level = clampf(level, min_zoom, max_zoom)
	
	var direction = (mouse_world_position - camera.global_position)
	var new_position = camera.global_position + direction - (direction / (zoom_level / old_zoom_level))
	
	camera.zoom = Vector2(zoom_level, zoom_level)
	camera.global_position = new_position

# Menu button signals
func _on_play_again_button_button_down() -> void:
	play_again.emit()
	self.queue_free()

func _on_exit_game_button_button_down() -> void:
	exit_to_menu.emit()
	self.queue_free()

# Shot speed button one signals
func _on_shot_speed_one_button_down() -> void:
	if shot_speed_one_maxed == false:
		var cost = 4 * (GameData.shot_speed_upgrade_one + 1)
		if GameData.currency >= cost:
			GameData.currency -= cost
			GameData.shot_speed_upgrade_one += 1
			GameData.update_stats()
			update_ui.emit()
			if GameData.shot_speed_upgrade_one >= 5:
				$CenterContainer/GridContainer/ShotSpeedOneControl/ShotSpeedOne.disabled = true
				shot_speed_one_maxed = true
				$CenterContainer/GridContainer/ShotSpeedOneControl/ShotSpeedOne/Label.text = "Shot Speed\n Maxed"
			if shot_speed_one_maxed == false:
				$CenterContainer/GridContainer/ShotSpeedOneControl/ShotSpeedOne/Label.text = "Shot Speed +35\n Cost: %d   %d/5" % [(4 * (GameData.shot_speed_upgrade_one + 1)), GameData.shot_speed_upgrade_one]
			if GameData.shot_speed_upgrade_one >= 2:
				$CenterContainer/GridContainer/FireRateOne/FireRateOneButton.visible = true

func _on_shot_speed_one_mouse_entered() -> void:
	if shot_speed_one_maxed:
		$CenterContainer/GridContainer/ShotSpeedOneControl/ShotSpeedOne/Label.text = "Shot Speed\n Maxed"
	elif shot_speed_one_maxed == false:
		$CenterContainer/GridContainer/ShotSpeedOneControl/ShotSpeedOne/Label.text = "Shot Speed +35\n Cost: %d   %d/5" % [(4 * (GameData.shot_speed_upgrade_one + 1)), GameData.shot_speed_upgrade_one]
	$CenterContainer/GridContainer/ShotSpeedOneControl/ShotSpeedOne/Label.visible = true
	
func _on_shot_speed_one_mouse_exited() -> void:
	$CenterContainer/GridContainer/ShotSpeedOneControl/ShotSpeedOne/Label.visible = false
	
# Basic square spawn button one signals
func _on_basic_square_spawn_one_button_down() -> void:
	if square_spawn_one_maxed == false:
		var cost = 3 * (GameData.basic_square_spawn_upgrade + 1)
		if GameData.currency >= cost:
			GameData.currency -= cost
			GameData.basic_square_spawn_upgrade += 1
			GameData.update_stats()
			PlayerData.update_player_stats()
			update_ui.emit()
			if GameData.basic_square_spawn_upgrade >= 10:
				$CenterContainer/GridContainer/BasicSquareSpawnOneControl/BasicSquareSpawnOne.disabled = true
				square_spawn_one_maxed = true
				$CenterContainer/GridContainer/BasicSquareSpawnOneControl/BasicSquareSpawnOne/Label.text = "Square Spawn\n Maxed"
			if square_spawn_one_maxed == false:
				$CenterContainer/GridContainer/BasicSquareSpawnOneControl/BasicSquareSpawnOne/Label.text = "Square Spawn +2\n Cost: %d   %d/10" % [(3 * (GameData.basic_square_spawn_upgrade + 1)), GameData.basic_square_spawn_upgrade]
			if GameData.basic_square_spawn_upgrade >= 1:
				$CenterContainer/GridContainer/BasicSquareRewardOneControl/BasicSquareRewardOne.visible = true
				$CenterContainer/GridContainer/PlayerSpeedOne/PlayerSpeedOneButton.visible = true
				$CenterContainer/GridContainer/ShotSpeedOneControl/ShotSpeedOne.visible = true
				$CenterContainer/GridContainer/ShotCountOneControl/ShotCountOne.visible = true

func _on_basic_square_spawn_one_mouse_entered() -> void:
	if square_spawn_one_maxed:
		$CenterContainer/GridContainer/BasicSquareSpawnOneControl/BasicSquareSpawnOne/Label.text = "Square Spawn\n Maxed"
	elif square_spawn_one_maxed == false:
		$CenterContainer/GridContainer/BasicSquareSpawnOneControl/BasicSquareSpawnOne/Label.text = "Square Spawn +2\n Cost: %d   %d/10" % [(3 * (GameData.basic_square_spawn_upgrade + 1)), GameData.basic_square_spawn_upgrade]
	$CenterContainer/GridContainer/BasicSquareSpawnOneControl/BasicSquareSpawnOne/Label.visible = true

func _on_basic_square_spawn_one_mouse_exited() -> void:
	$CenterContainer/GridContainer/BasicSquareSpawnOneControl/BasicSquareSpawnOne/Label.visible = false

# Basic square reward button one signals
func _on_basic_square_reward_one_button_down() -> void:
	if square_reward_one_maxed == false:
		var cost = 4 + int(pow(GameData.basic_square_reward_upgrade + 1, 2))
		if GameData.currency >= cost:
			GameData.currency -= cost
			GameData.basic_square_reward_upgrade += 1
			GameData.update_stats()
			update_ui.emit()
			if GameData.basic_square_reward_upgrade >= 10:
				$CenterContainer/GridContainer/BasicSquareRewardOneControl/BasicSquareRewardOne.disabled = true
				square_reward_one_maxed = true
				$CenterContainer/GridContainer/BasicSquareRewardOneControl/BasicSquareRewardOne/Label.text = "Square Reward\n Maxed"
			if square_reward_one_maxed == false:
				$CenterContainer/GridContainer/BasicSquareRewardOneControl/BasicSquareRewardOne/Label.text = "Square Reward +1\n Cost: %d   %d/10" % [(4 + int(pow(GameData.basic_square_reward_upgrade + 1, 2))), GameData.basic_square_reward_upgrade]
				

func _on_basic_square_reward_one_mouse_entered() -> void:
	if square_reward_one_maxed:
		$CenterContainer/GridContainer/BasicSquareRewardOneControl/BasicSquareRewardOne/Label.text = "Square Reward\n Maxed"
	elif square_reward_one_maxed == false:
		$CenterContainer/GridContainer/BasicSquareRewardOneControl/BasicSquareRewardOne/Label.text = "Square Reward +1\n Cost: %d   %d/10" % [(4 + int(pow(GameData.basic_square_reward_upgrade + 1, 2))), GameData.basic_square_reward_upgrade]
	$CenterContainer/GridContainer/BasicSquareRewardOneControl/BasicSquareRewardOne/Label.visible = true

func _on_basic_square_reward_one_mouse_exited() -> void:
	$CenterContainer/GridContainer/BasicSquareRewardOneControl/BasicSquareRewardOne/Label.visible = false

# Shot count upgrade one signals
func _on_shot_count_one_button_down() -> void:
	if shot_count_one_maxed == false:
		var cost = 50
		if GameData.currency >= cost:
			GameData.currency -= cost
			GameData.shot_count_upgrade_one += 1
			GameData.update_stats()
			PlayerData.update_player_stats()
			update_ui.emit()
			if GameData.shot_count_upgrade_one >= 1:
				$CenterContainer/GridContainer/ShotCountOneControl/ShotCountOne.disabled = true
				shot_count_one_maxed = true
				$CenterContainer/GridContainer/ShotCountOneControl/ShotCountOne/Label.text = "Shot Count\n Maxed"
			if shot_count_one_maxed == false:
				$CenterContainer/GridContainer/ShotCountOneControl/ShotCountOne/Label.text = "Shot Count +1\n Cost: %d   %d/1" % [50, GameData.shot_count_upgrade_one]

func _on_shot_count_one_mouse_entered() -> void:
	if shot_count_one_maxed:
		$CenterContainer/GridContainer/ShotCountOneControl/ShotCountOne/Label.text = "Shot Count\n Maxed"
	elif shot_count_one_maxed == false:
		$CenterContainer/GridContainer/ShotCountOneControl/ShotCountOne/Label.text = "Shot Count +1\n Cost: %d   %d/1" % [50, GameData.shot_count_upgrade_one]
	$CenterContainer/GridContainer/ShotCountOneControl/ShotCountOne/Label.visible = true

func _on_shot_count_one_mouse_exited() -> void:
	$CenterContainer/GridContainer/ShotCountOneControl/ShotCountOne/Label.visible = false

# player speed upgrade one signals
func _on_player_speed_one_button_button_down() -> void:
	if player_speed_one_maxed == false:
		var cost = 10 * (GameData.player_speed_upgrade_one + 1)
		if GameData.currency >= cost:
			GameData.currency -= cost
			GameData.player_speed_upgrade_one += 1
			GameData.update_stats()
			PlayerData.update_player_stats()
			update_ui.emit()
			if GameData.player_speed_upgrade_one >= 5:
				$CenterContainer/GridContainer/PlayerSpeedOne/PlayerSpeedOneButton.disabled = true
				player_speed_one_maxed = true
				$CenterContainer/GridContainer/PlayerSpeedOne/PlayerSpeedOneButton/Label.text = "Player Speed\n Maxed"
			if player_speed_one_maxed == false:
				$CenterContainer/GridContainer/PlayerSpeedOne/PlayerSpeedOneButton/Label.text = "Player Speed +20\n Cost: %d   %d/5" % [(10 * (GameData.player_speed_upgrade_one + 1)), GameData.player_speed_upgrade_one]

func _on_player_speed_one_button_mouse_entered() -> void:
	if player_speed_one_maxed:
		$CenterContainer/GridContainer/PlayerSpeedOne/PlayerSpeedOneButton/Label.text = "Player Speed\n Maxed"
	elif player_speed_one_maxed == false:
		$CenterContainer/GridContainer/PlayerSpeedOne/PlayerSpeedOneButton/Label.text = "Player Speed +20\n Cost: %d   %d/5" % [(10 * (GameData.player_speed_upgrade_one + 1)), GameData.player_speed_upgrade_one]
	$CenterContainer/GridContainer/PlayerSpeedOne/PlayerSpeedOneButton/Label.visible = true

func _on_player_speed_one_button_mouse_exited() -> void:
	$CenterContainer/GridContainer/PlayerSpeedOne/PlayerSpeedOneButton/Label.visible = false

# Fire rate upgrade one signals
func _on_fire_rate_one_button_button_down() -> void:
	if fire_rate_one_maxed == false:
		var cost = 10 * (GameData.fire_rate_upgrade_one + 1)
		if GameData.currency >= cost:
			GameData.currency -= cost
			GameData.fire_rate_upgrade_one += 1
			GameData.update_stats()
			PlayerData.update_player_stats()
			update_ui.emit()
			if GameData.fire_rate_upgrade_one >= 5:
				$CenterContainer/GridContainer/FireRateOne/FireRateOneButton.disabled = true
				fire_rate_one_maxed = true
				$CenterContainer/GridContainer/FireRateOne/FireRateOneButton/Label.text = "Fire Rate\n Maxed"
			if fire_rate_one_maxed == false:
				$CenterContainer/GridContainer/FireRateOne/FireRateOneButton/Label.text = "Fire Rate -.04s\n Cost: %d   %d/5" % [10 * (GameData.fire_rate_upgrade_one + 1), GameData.fire_rate_upgrade_one]

func _on_fire_rate_one_button_mouse_entered() -> void:
	if fire_rate_one_maxed:
		$CenterContainer/GridContainer/FireRateOne/FireRateOneButton/Label.text = "Fire Rate\n Maxed"
	elif fire_rate_one_maxed == false:
		$CenterContainer/GridContainer/FireRateOne/FireRateOneButton/Label.text = "Fire Rate -.04s\n Cost: %d   %d/5" % [10 * (GameData.fire_rate_upgrade_one + 1), GameData.fire_rate_upgrade_one]
	$CenterContainer/GridContainer/FireRateOne/FireRateOneButton/Label.visible = true

func _on_fire_rate_one_button_mouse_exited() -> void:
	$CenterContainer/GridContainer/FireRateOne/FireRateOneButton/Label.visible = false
