extends CharacterBody3D

@export var move_speed := 1.25
@export var notice_distance := 11.0
var target: Node3D
var wander_origin := Vector3.ZERO
var time_offset := 0.0
var visual: MeshInstance3D

func _ready() -> void:
	wander_origin = global_position
	time_offset = randf() * 4.0
	_make_shape()

func set_target(value: Node3D) -> void:
	target = value

func _physics_process(delta: float) -> void:
	time_offset += delta
	if target == null or not is_instance_valid(target):
		return
	var to_player := target.global_position - global_position
	to_player.y = 0.0
	var distance := to_player.length()
	var direction := Vector3.ZERO
	if distance < notice_distance and distance > 1.8:
		direction = to_player.normalized()
	elif distance >= notice_distance:
		var drift := Vector3(sin(time_offset * 0.45), 0.0, cos(time_offset * 0.35)) * 0.25
		direction = (wander_origin + drift - global_position).normalized()
	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed
	move_and_slide()
	if distance > 0.1:
		look_at(Vector3(target.global_position.x, global_position.y, target.global_position.z), Vector3.UP)

func _make_shape() -> void:
	var collision := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.42
	capsule.height = 1.85
	collision.shape = capsule
	collision.position.y = 0.92
	add_child(collision)
	visual = MeshInstance3D.new()
	var mesh := CapsuleMesh.new()
	mesh.radius = 0.42
	mesh.height = 1.85
	visual.mesh = mesh
	visual.position.y = 0.92
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.10, 0.13, 0.14)
	material.roughness = 1.0
	material.emission_enabled = true
	material.emission = Color(0.015, 0.045, 0.05)
	visual.material_override = material
	add_child(visual)
