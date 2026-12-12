extends CharacterBody2D

@export var walk_speed := 65.0
var target := Vector2.ZERO
var pause := 0.0
var tint := Color("#d98a55")

func _ready() -> void:
	z_index = 10
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	tint = [Color("#d98a55"), Color("#7c9fc7"), Color("#d5b66a"), Color("#79a978")][rng.randi_range(0, 3)]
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
	draw_ellipse(Vector2(0, 20), Vector2(12, 5), Color(0, 0, 0, 0.2))
	draw_rect(Rect2(-9, -3, 18, 19), tint)
	draw_rect(Rect2(-8, -15, 16, 13), Color("#e7b991"))
	draw_rect(Rect2(-9, -18, 18, 6), Color("#3a2a22"))
	draw_rect(Rect2(-5, -10, 3, 3), Color("#29211c"))
	draw_rect(Rect2(3, -10, 3, 3), Color("#29211c"))
	draw_rect(Rect2(-8, 16, 6, 7), Color("#49342b"))
	draw_rect(Rect2(2, 16, 6, 7), Color("#49342b"))
