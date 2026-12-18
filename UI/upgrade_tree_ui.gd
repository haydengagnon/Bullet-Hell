extends CanvasLayer

@onready var camera = $UpgradeCamera
var position_before_drag_event: Vector2
var position_before_drag_camera: Vector2
var dragging: bool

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

func _on_shot_speed_one_button_down() -> void:
	pass # Replace with function body.
