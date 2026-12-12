extends CharacterBody2D

@export var walk_speed := 65.0
var target := Vector2.ZERO
var pause := 0.0
var tint := Color("#d98a55")

func _ready() -> void:
	z_index = 10
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	tint = [Color("#b87851"), Color("#6889a5"), Color("#b89b5c"), Color("#668b69")][rng.randi_range(0, 3)]
	_pick_target()

func _physics_process(delta: float) -> void:
	if pause > 0.0:
		pause -= delta
		velocity = Vector2.ZERO
	else:
		var direction := global_position.direction_to(target)
		velocity = direction * walk_speed
		if global_position.distance_to(target) < 8.0:
			_pick_target()
	move_and_slide()
	queue_redraw()

func _pick_target() -> void:
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	target = Vector2(rng.randf_range(180, 2600), rng.randf_range(180, 2200))
	pause = rng.randf_range(0.8, 3.0)

func _draw() -> void:
	draw_circle(Vector2(0, 20), 12, Color(0.08, 0.12, 0.08, 0.2))
	draw_rounded_rect(Rect2(-9, -3, 18, 19), 6, tint)
	draw_rounded_rect(Rect2(-8, -15, 16, 13), 6, Color("#d8a47e"))
	draw_ellipse(Vector2(0, -16), Vector2(9, 5), Color("#35271f"))
	draw_circle(Vector2(-3, -10), 1.2, Color("#29211c"))
	draw_circle(Vector2(3, -10), 1.2, Color("#29211c"))
	draw_rounded_rect(Rect2(-8, 16, 6, 8), 3, Color("#49342b"))
	draw_rounded_rect(Rect2(2, 16, 6, 8), 3, Color("#49342b"))
