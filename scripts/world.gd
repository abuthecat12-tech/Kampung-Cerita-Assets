extends Node2D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const VILLAGER_SCRIPT = preload("res://scripts/villager.gd")
const WORLD_SIZE := Vector2(3200, 2400)

var player: CharacterBody2D
var day_minutes := 8.0 * 60.0
var day_count := 1
var status_label: Label

func _ready() -> void:
	queue_redraw()
	_spawn_player()
	_spawn_villagers(18)
	_build_hud()
	print("KAMPUNG CERITA — dunia 2D top-down siap.")

func _process(delta: float) -> void:
	day_minutes += delta * 2.0
	if day_minutes >= 1440.0:
		day_minutes = 0.0
		day_count += 1
	if is_instance_valid(status_label):
		status_label.text = "KAMPUNG CERITA   •   HARI %d   •   %02d:%02d" % [day_count, int(day_minutes / 60.0), int(fmod(day_minutes, 60.0))]

func _draw() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 7212026
	# Tanah rumput bertekstur lembut, tanpa pola kotak pixel.
	draw_rect(Rect2(Vector2.ZERO, WORLD_SIZE), Color("#65965a"))
	for i in range(1600):
		var p := Vector2(rng.randf_range(0, WORLD_SIZE.x), rng.randf_range(0, WORLD_SIZE.y))
		var r := rng.randf_range(1.5, 5.0)
		var c := [Color("#76a766"), Color("#58884f"), Color("#86ad6c"), Color("#6c9c5c")][rng.randi_range(0, 3)]
		draw_circle(p, r, c)
	# Sungai dan tepi tanah.
	draw_rect(Rect2(2730, 0, 470, 2400), Color("#438eaa"))
	draw_rect(Rect2(2705, 0, 28, 2400), Color("#a6a078"))
	for y in range(0, 2400, 90):
		draw_line(Vector2(2780, y), Vector2(3150, y + 25), Color("#75b8c4"), 3.0)
	# Jalan tanah dengan bahu dan variasi warna alami.
	_draw_road(Rect2(0, 1100, 2800, 150))
	_draw_road(Rect2(850, 0, 150, 2400))
	_draw_road(Rect2(1600, 650, 150, 1750))
	# Sawah berpetak dan pematang.
	for i in range(4):
		var r := Rect2(2050 + (i % 2) * 300, 220 + int(i / 2) * 260, 250, 190)
		draw_rect(r, Color("#78a99a"))
		draw_rect(Rect2(r.position + Vector2(8, 8), r.size - Vector2(16, 16)), Color("#9bc4a0"))
		for row in range(4):
			for col in range(7):
				draw_line(r.position + Vector2(20 + col * 30, 24 + row * 36), r.position + Vector2(20 + col * 30, 38 + row * 36), Color("#477b4b"), 2.0)
	# Bangunan kampung: bayangan, dinding, atap, teras dan jendela.
	_draw_house(Vector2(300, 450), Color("#d9c4a0"), Color("#86513c"), "RUMAH")
	_draw_house(Vector2(1250, 350), Color("#d6d0bd"), Color("#536f78"), "WARUNG")
	_draw_house(Vector2(1900, 900), Color("#e1c18e"), Color("#965a42"), "BALAI DESA")
	_draw_house(Vector2(400, 1550), Color("#d5c3a5"), Color("#70503d"), "RUMAH")
	_draw_house(Vector2(2100, 1650), Color("#d4d0bd"), Color("#526d79"), "TOKO")
	# Pohon dan semak tersebar, menyisakan jalur jalan.
	for i in range(105):
		var p := Vector2(rng.randf_range(80, 2600), rng.randf_range(80, 2300))
		if absf(p.y - 1175) < 155 or absf(p.x - 925) < 155 or absf(p.x - 1675) < 155:
			continue
		if p.x > 2000 and p.y < 800:
			continue
		_draw_tree(p, rng.randf_range(0.8, 1.25))

func _draw_road(rect: Rect2) -> void:
	draw_rect(Rect2(rect.position + Vector2(0, 8), rect.size), Color("#a58b68"))
	draw_rect(rect, Color("#c4ad88"))
	for i in range(45):
		var p := Vector2(randf_range(rect.position.x, rect.end.x), randf_range(rect.position.y, rect.end.y))
		draw_circle(p, randf_range(1.5, 3.5), Color("#b49a75"))

func _draw_house(pos: Vector2, wall: Color, roof: Color, label: String) -> void:
	draw_rect(Rect2(pos + Vector2(12, 24), Vector2(190, 145)), Color(0.12, 0.16, 0.12, 0.22))
	draw_rect(Rect2(pos + Vector2(0, 8), Vector2(190, 132)), wall.darkened(0.12))
	draw_colored_polygon(PackedVector2Array([pos + Vector2(-18, 18), pos + Vector2(95, -48), pos + Vector2(218, 18), pos + Vector2(190, 45), pos + Vector2(0, 45)]), roof)
	draw_line(pos + Vector2(-8, 20), pos + Vector2(95, -40), roof.lightened(0.3), 4.0)
	draw_rect(Rect2(pos + Vector2(76, 76), Vector2(38, 64)), Color("#654a36"))
	draw_rect(Rect2(pos + Vector2(18, 48), Vector2(40, 36)), Color("#75aeb8"))
	draw_rect(Rect2(pos + Vector2(132, 48), Vector2(40, 36)), Color("#75aeb8"))
	draw_line(pos + Vector2(38, 48), pos + Vector2(38, 84), Color("#eee4ce"), 3.0)
	draw_line(pos + Vector2(152, 48), pos + Vector2(152, 84), Color("#eee4ce"), 3.0)
	draw_rect(Rect2(pos + Vector2(62, 140), Vector2(68, 12)), Color("#9a8061"))
	draw_string(ThemeDB.fallback_font, pos + Vector2(55, 178), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#fff4df"))

func _draw_tree(pos: Vector2, scale: float) -> void:
	var s := 34.0 * scale
	draw_ellipse(pos + Vector2(5, 20 * scale), Vector2(s * 1.05, s * 0.45), Color(0.12, 0.18, 0.12, 0.2))
	draw_rect(Rect2(pos + Vector2(-7, -2), Vector2(14, 34) * scale), Color("#79553a"))
	draw_circle(pos + Vector2(-12 * scale, -12 * scale), s * 0.78, Color("#397448"))
	draw_circle(pos + Vector2(13 * scale, -18 * scale), s * 0.86, Color("#477f4c"))
	draw_circle(pos + Vector2(0, -35 * scale), s * 0.75, Color("#568b50"))
	draw_circle(pos + Vector2(-12 * scale, -35 * scale), s * 0.25, Color("#79a963"))
	draw_circle(pos + Vector2(18 * scale, -22 * scale), s * 0.22, Color("#79a963"))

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
	status_label.add_theme_color_override("font_color", Color("#fff4df"))
	status_label.text = "Memuat Kampung Cerita..."
	panel.add_child(status_label)
	var help := Label.new()
	help.position = Vector2(20, 68)
	help.add_theme_font_size_override("font_size", 17)
	help.add_theme_color_override("font_color", Color("#ffffff"))
	help.text = "Gerakkan karakter dengan joystick layar atau tombol WASD / panah"
	layer.add_child(help)
