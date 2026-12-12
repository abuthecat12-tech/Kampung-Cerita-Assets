extends Node2D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const VILLAGER_SCRIPT = preload("res://scripts/villager.gd")
const WORLD_SIZE := Vector2(3200, 2400)
const TILE := 64

var player: CharacterBody2D
var day_minutes := 8.0 * 60.0
var day_count := 1
var status_label: Label

func _ready() -> void:
	queue_redraw()
	_spawn_player()
	_spawn_villagers(14)
	_build_hud()
	print("KAMPUNG CERITA 2D siap.")

func _process(delta: float) -> void:
	day_minutes += delta * 2.0
	if day_minutes >= 24.0 * 60.0:
		day_minutes = 0.0
		day_count += 1
	if is_instance_valid(status_label):
		status_label.text = "KAMPUNG CERITA   |   HARI %d   |   %02d:%02d" % [day_count, int(day_minutes / 60.0), int(fmod(day_minutes, 60.0))]

func _draw() -> void:
	# Lahan rumput dasar dengan pola ubin halus.
	draw_rect(Rect2(Vector2.ZERO, WORLD_SIZE), Color("#5f9b50"))
	var rng := RandomNumberGenerator.new()
	rng.seed = 7212026
	for y in range(0, int(WORLD_SIZE.y), TILE):
		for x in range(0, int(WORLD_SIZE.x), TILE):
			var shade := rng.randf_range(-0.035, 0.035)
			var c := Color(0.38 + shade, 0.62 + shade, 0.31 + shade)
			draw_rect(Rect2(x, y, TILE, TILE), c)
			for j in range(3):
				var dot := Vector2(x + rng.randf_range(6, 58), y + rng.randf_range(6, 58))
				draw_rect(Rect2(dot, Vector2(3, 3)), Color("#78ad5c"))
	# Sungai di sisi timur.
	draw_rect(Rect2(2730, 0, 470, 2400), Color("#4a9fc0"))
	for y in range(0, 2400, 48):
		draw_line(Vector2(2750, y), Vector2(3150, y + 16), Color("#77c4d4"), 4.0)
	# Jalan kampung dan cabang.
	draw_rect(Rect2(0, 1100, 2800, 150), Color("#c5a77a"))
	draw_rect(Rect2(850, 0, 150, 2400), Color("#c5a77a"))
	draw_rect(Rect2(1600, 650, 150, 1750), Color("#c5a77a"))
	draw_line(Vector2(0, 1175), Vector2(2700, 1175), Color("#e4c99b"), 5.0)
	# Petak sawah.
	for i in range(4):
		var r := Rect2(2050 + (i % 2) * 300, 220 + (i / 2) * 260, 250, 190)
		draw_rect(r, Color("#78b7a0"))
		draw_rect(Rect2(r.position + Vector2(10, 10), r.size - Vector2(20, 20)), Color("#9acb9b"), false, 5.0)
	# Rumah dan fasilitas kampung.
	_draw_house(Vector2(300, 450), Color("#e6c99c"), Color("#8b4b35"), "RUMAH")
	_draw_house(Vector2(1250, 350), Color("#d9d5bd"), Color("#4f7184"), "WARUNG")
	_draw_house(Vector2(1900, 900), Color("#e8bd83"), Color("#9a5438"), "BALAI DESA")
	_draw_house(Vector2(400, 1550), Color("#d8c6a7"), Color("#6d4937"), "RUMAH")
	_draw_house(Vector2(2100, 1650), Color("#d8d0b8"), Color("#4d6d83"), "TOKO")
	# Pepohonan tersebar, tidak menutup jalan.
	for i in range(90):
		var p := Vector2(rng.randf_range(80, 2600), rng.randf_range(80, 2300))
		if absf(p.y - 1175) < 145 or absf(p.x - 925) < 145 or absf(p.x - 1675) < 145:
			continue
		if p.x > 2000 and p.y < 800:
			continue
		_draw_tree(p, rng.randf_range(0.8, 1.2))

func _draw_house(pos: Vector2, wall: Color, roof: Color, label: String) -> void:
	draw_rect(Rect2(pos + Vector2(8, 18), Vector2(190, 140)), Color(0, 0, 0, 0.18))
	draw_rect(Rect2(pos, Vector2(190, 132)), wall)
	draw_rect(Rect2(pos + Vector2(-12, -28), Vector2(214, 72)), roof)
	draw_rect(Rect2(pos + Vector2(76, 68), Vector2(38, 64)), Color("#65442f"))
	draw_rect(Rect2(pos + Vector2(20, 42), Vector2(38, 34)), Color("#8cc7d2"))
	draw_rect(Rect2(pos + Vector2(132, 42), Vector2(38, 34)), Color("#8cc7d2"))
	draw_rect(Rect2(pos + Vector2(20, 42), Vector2(38, 4)), Color("#f4e7c7"))
	draw_string(ThemeDB.fallback_font, pos + Vector2(54, 158), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color("#fff4d8"))

func _draw_tree(pos: Vector2, scale: float) -> void:
	var s := 28.0 * scale
	draw_rect(Rect2(pos + Vector2(-7, 0), Vector2(14, 28) * scale), Color("#765039"))
	draw_circle(pos + Vector2(0, -12 * scale), s, Color("#286b3b"))
	draw_circle(pos + Vector2(-15 * scale, -4 * scale), s * 0.72, Color("#347e42"))
	draw_circle(pos + Vector2(15 * scale, -3 * scale), s * 0.72, Color("#3c8848"))
	draw_circle(pos + Vector2(-7 * scale, -22 * scale), s * 0.35, Color("#67a957"))

func _spawn_player() -> void:
	player = CharacterBody2D.new()
	player.name = "Pemain"
	player.set_script(PLAYER_SCRIPT)
	player.position = Vector2(700, 1200)
	add_child(player)

func _spawn_villagers(amount: int) -> void:
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	for i in range(amount):
		var npc := CharacterBody2D.new()
		npc.set_script(VILLAGER_SCRIPT)
		npc.position = Vector2(rng.randf_range(250, 2450), rng.randf_range(250, 2150))
		add_child(npc)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.position = Vector2(18, 18)
	layer.add_child(panel)
	status_label = Label.new()
	status_label.add_theme_font_size_override("font_size", 22)
	status_label.add_theme_color_override("font_color", Color("#fff4d8"))
	status_label.text = "Memuat Kampung Cerita..."
	panel.add_child(status_label)
	var help := Label.new()
	help.position = Vector2(20, 68)
	help.add_theme_font_size_override("font_size", 17)
	help.add_theme_color_override("font_color", Color("#ffffff"))
	help.text = "Gerakkan karakter dengan joystick layar atau tombol WASD / panah"
	layer.add_child(help)
