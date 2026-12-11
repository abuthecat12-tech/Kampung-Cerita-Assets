extends Node3D

const VILLAGER_SCENE_SCRIPT = preload("res://scripts/villager.gd")
const CAMERA_SCRIPT = preload("res://scripts/camera_controller.gd")

@export_range(1, 30) var starting_villagers: int = 8

var villagers: Array[Node3D] = []
var time_of_day: float = 8.0
var day_count: int = 1
var sun: DirectionalLight3D
var sky_environment: Environment
var info_label: Label

func _ready() -> void:
	_build_environment()
	_build_ground()
	_build_village()
	_build_camera()
	_build_ui()
	for i in range(starting_villagers):
		_spawn_villager()
	print("Kampung Cerita 3D siap. Selamat datang!")

func _process(delta: float) -> void:
	time_of_day += delta * 0.035
	if time_of_day >= 24.0:
		time_of_day = 0.0
		day_count += 1
	_update_daylight()
	if is_instance_valid(info_label):
		info_label.text = "Hari %d  |  %02d:%02d  |  Penduduk: %d" % [day_count, int(time_of_day), int(fposmod(time_of_day * 60.0, 60.0)), villagers.size()]

func _build_environment() -> void:
	var world_env := WorldEnvironment.new()
	sky_environment = Environment.new()
	sky_environment.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.18, 0.42, 0.72)
	sky_mat.sky_horizon_color = Color(0.72, 0.83, 0.91)
	sky.sky_material = sky_mat
	sky_environment.sky = sky
	sky_environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	sky_environment.ambient_light_color = Color(0.72, 0.78, 0.82)
	sky_environment.ambient_light_energy = 0.8
	world_env.environment = sky_environment
	add_child(world_env)

	sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48.0, -35.0, 0.0)
	sun.light_energy = 1.2
	sun.shadow_enabled = true
	add_child(sun)

func _build_ground() -> void:
	var body := StaticBody3D.new()
	body.name = "Tanah"
	add_child(body)
	var mesh := BoxMesh.new()
	mesh.size = Vector3(80.0, 0.5, 80.0)
	var ground := MeshInstance3D.new()
	ground.mesh = mesh
	ground.position.y = -0.25
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.30, 0.52, 0.25)
	ground.material_override = mat
	body.add_child(ground)
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = mesh.size
	shape.shape = box
	shape.position.y = -0.25
	body.add_child(shape)

func _build_village() -> void:
	var buildings := Node3D.new()
	buildings.name = "Bangunan"
	add_child(buildings)
	var positions := [Vector3(-9, 0, -7), Vector3(0, 0, -9), Vector3(9, 0, -7), Vector3(-9, 0, 7), Vector3(0, 0, 9), Vector3(9, 0, 7)]
	for i in range(positions.size()):
		_make_house(buildings, positions[i], i)

	# Jalan utama dan jalan silang.
	_make_box(buildings, Vector3(0, 0.02, 0), Vector3(25, 0.05, 2.2), Color(0.68, 0.57, 0.40))
	_make_box(buildings, Vector3(0, 0.025, 0), Vector3(2.0, 0.06, 25), Color(0.68, 0.57, 0.40))

	for p in [Vector3(-16, 0, -14), Vector3(16, 0, -14), Vector3(-16, 0, 14), Vector3(16, 0, 14), Vector3(-18, 0, 0), Vector3(18, 0, 0)]:
		_make_tree(buildings, p)

func _make_house(parent: Node3D, pos: Vector3, variant: int) -> void:
	var house := Node3D.new()
	house.position = pos
	parent.add_child(house)
	var wall_colors := [Color(0.88, 0.75, 0.55), Color(0.82, 0.84, 0.78), Color(0.76, 0.61, 0.43)]
	_make_box(house, Vector3(0, 1.0, 0), Vector3(4.2, 2.0, 3.6), wall_colors[variant % wall_colors.size()])
	_make_box(house, Vector3(0, 2.35, 0), Vector3(4.8, 0.35, 4.2), Color(0.42, 0.20, 0.13))
	_make_box(house, Vector3(0, 2.75, 0), Vector3(4.0, 0.25, 3.8), Color(0.50, 0.24, 0.15))
	_make_box(house, Vector3(0, 0.55, 1.83), Vector3(0.9, 1.1, 0.08), Color(0.30, 0.18, 0.10))

func _make_tree(parent: Node3D, pos: Vector3) -> void:
	var tree := Node3D.new()
	tree.position = pos
	parent.add_child(tree)
	_make_box(tree, Vector3(0, 1.0, 0), Vector3(0.35, 2.0, 0.35), Color(0.34, 0.22, 0.12))
	var crown := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = 1.25
	sphere.height = 2.5
	crown.mesh = sphere
	crown.position.y = 2.5
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.16, 0.39, 0.17)
	crown.material_override = mat
	tree.add_child(crown)

func _make_box(parent: Node3D, pos: Vector3, dimensions: Vector3, color: Color) -> void:
	var mesh_instance := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = dimensions
	mesh_instance.mesh = box
	mesh_instance.position = pos
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.95
	mesh_instance.material_override = material
	parent.add_child(mesh_instance)

func _build_camera() -> void:
	var camera := Camera3D.new()
	camera.name = "Kamera"
	camera.position = Vector3(23, 23, 23)
	camera.fov = 55.0
	add_child(camera)
	camera.look_at(Vector3.ZERO, Vector3.UP)
	camera.set_script(CAMERA_SCRIPT)

func _build_ui() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.position = Vector2(16, 16)
	layer.add_child(panel)
	info_label = Label.new()
	info_label.add_theme_font_size_override("font_size", 18)
	info_label.text = "Memuat desa..."
	panel.add_child(info_label)

	var hint := Label.new()
	hint.position = Vector2(16, 58)
	hint.text = "Geser layar: putar kamera  |  Cubit/scroll: zoom"
	layer.add_child(hint)

func _spawn_villager() -> void:
	var villager := CharacterBody3D.new()
	villager.set_script(VILLAGER_SCENE_SCRIPT)
	villager.position = Vector3(randf_range(-5.0, 5.0), 0.0, randf_range(-5.0, 5.0))
	add_child(villager)
	villagers.append(villager)

func _update_daylight() -> void:
	var daylight := clampf(sin((time_of_day - 6.0) / 12.0 * PI), 0.12, 1.0)
	sun.light_energy = lerpf(0.12, 1.2, daylight)
	sun.rotation_degrees.x = lerpf(-5.0, -75.0, daylight)
