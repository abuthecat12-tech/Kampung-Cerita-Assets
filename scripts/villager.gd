extends CharacterBody3D

@export var walk_speed: float = 1.4
var destination := Vector3.ZERO
var wait_time := 0.0
var body_mesh: MeshInstance3D

func _ready() -> void:
	floor_snap_length = 0.3
	var collision := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.28
	capsule.height = 1.5
	collision.shape = capsule
	collision.position.y = 0.75
	add_child(collision)

	body_mesh = MeshInstance3D.new()
	var mesh := CapsuleMesh.new()
	mesh.radius = 0.28
	mesh.height = 1.5
	body_mesh.mesh = mesh
	body_mesh.position.y = 0.75
	var material := StandardMaterial3D.new()
	material.albedo_color = [Color(0.82, 0.35, 0.22), Color(0.22, 0.42, 0.75), Color(0.88, 0.72, 0.30), Color(0.35, 0.62, 0.38)][randi() % 4]
	body_mesh.material_override = material
	add_child(body_mesh)
	_pick_destination()

func _physics_process(delta: float) -> void:
	if wait_time > 0.0:
		wait_time -= delta
		velocity.x = move_toward(velocity.x, 0.0, walk_speed * delta * 3.0)
		velocity.z = move_toward(velocity.z, 0.0, walk_speed * delta * 3.0)
	else:
		var direction := Vector3(destination.x - global_position.x, 0.0, destination.z - global_position.z).normalized()
		velocity.x = direction.x * walk_speed
		velocity.z = direction.z * walk_speed
		if global_position.distance_to(destination) < 0.6:
			_pick_destination()
	if not is_on_floor():
		velocity.y -= 18.0 * delta
	else:
		velocity.y = 0.0
	move_and_slide()
	if Vector2(velocity.x, velocity.z).length() > 0.1:
		body_mesh.rotation.y = atan2(-velocity.x, -velocity.z)

func _pick_destination() -> void:
	destination = Vector3(randf_range(-11.0, 11.0), 0.0, randf_range(-11.0, 11.0))
	wait_time = randf_range(0.5, 2.5)
