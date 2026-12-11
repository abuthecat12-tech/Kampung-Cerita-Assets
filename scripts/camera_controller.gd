extends Camera3D

var orbit_distance: float = 34.0
var orbit_yaw: float = 0.78
var orbit_pitch: float = 0.62
var drag_last := Vector2.ZERO
var dragging := false

func _ready() -> void:
	_update_camera()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		dragging = event.pressed
		drag_last = event.position
	elif event is InputEventScreenDrag:
		orbit_yaw -= event.relative.x * 0.006
		orbit_pitch = clampf(orbit_pitch + event.relative.y * 0.004, 0.18, 1.15)
		_update_camera()
	elif event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			orbit_distance = maxf(12.0, orbit_distance - 2.0)
			_update_camera()
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			orbit_distance = minf(60.0, orbit_distance + 2.0)
			_update_camera()
	elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		orbit_yaw -= event.relative.x * 0.006
		orbit_pitch = clampf(orbit_pitch + event.relative.y * 0.004, 0.18, 1.15)
		_update_camera()

func _update_camera() -> void:
	var target := Vector3(0.0, 0.0, 0.0)
	var horizontal := orbit_distance * cos(orbit_pitch)
	position = target + Vector3(sin(orbit_yaw) * horizontal, orbit_distance * sin(orbit_pitch), cos(orbit_yaw) * horizontal)
	look_at(target, Vector3.UP)
