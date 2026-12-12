extends CharacterBody2D

@export var move_speed := 230.0
var touch_vector := Vector2.ZERO
var touch_active := false
var touch_origin := Vector2.ZERO
var facing := Vector2.DOWN

func _ready() -> void:
	z_index = 20
	var camera := Camera2D.new()
	camera.name = "Camera2D"
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 6.0
	camera.zoom = Vector2(1.25, 1.25)
	add_child(camera)
	camera.make_current()

func _physics_process(_delta: float) -> void:
	var keyboard := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := keyboard if keyboard.length() > 0.1 else touch_vector
	velocity = direction.normalized() * move_speed
	if direction.length() > 0.1:
		facing = direction
	move_and_slide()
	position.x = clampf(position.x, 32.0, 3168.0)
	position.y = clampf(position.y, 32.0, 2368.0)
	queue_redraw()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and event.position.x < get_viewport_rect().size.x * 0.48 and event.position.y > get_viewport_rect().size.y * 0.48:
			touch_active = true
			touch_origin = event.position
			touch_vector = Vector2.ZERO
		elif not event.pressed and touch_active:
			touch_active = false
			touch_vector = Vector2.ZERO
	elif event is InputEventScreenDrag and touch_active:
		touch_vector = ((event.position - touch_origin) / 70.0).limit_length(1.0)

func _draw() -> void:
	# Bayangan dan karakter pixel-art HD.
	draw_ellipse(Vector2(0, 27), Vector2(19, 7), Color(0, 0, 0, 0.25))
	draw_rect(Rect2(-13, -8, 26, 30), Color("#315d9b"))
	draw_rect(Rect2(-10, -18, 20, 18), Color("#e9b98e"))
	draw_rect(Rect2(-11, -21, 22, 8), Color("#33251e"))
	draw_rect(Rect2(-7, -12, 4, 4), Color("#29211c"))
	draw_rect(Rect2(3, -12, 4, 4), Color("#29211c"))
	draw_rect(Rect2(-13, 18, 10, 10), Color("#49342b"))
	draw_rect(Rect2(3, 18, 10, 10), Color("#49342b"))
	draw_rect(Rect2(-13, -5, 26, 4), Color("#477fc1"))
	draw_string(ThemeDB.fallback_font, Vector2(-30, -31), "KAMU", HORIZONTAL_ALIGNMENT_LEFT, 60, 12, Color.WHITE)
