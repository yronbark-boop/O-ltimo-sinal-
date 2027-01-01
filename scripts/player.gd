extends CharacterBody3D

@export var walk_speed := 4.0
@export var sprint_speed := 6.2
@export var mouse_sensitivity := 0.0022
@export var gravity := 18.0

var camera_pivot: Node3D
var camera: Camera3D
var flashlight: SpotLight3D
var camera_pitch := -0.12
var mobile_hud: Control
var controller_flashlight_was_pressed := false

func _ready() -> void:
	_make_body()
	_make_camera()
	_make_flashlight()
	var huds := get_tree().get_nodes_in_group("mobile_hud")
	if not huds.is_empty():
		mobile_hud = huds[0]
	if not OS.has_feature("mobile"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_rotate_camera(event.relative)
	if event is InputEventScreenDrag and event.position.x > get_viewport().get_visible_rect().size.x * 0.48:
		_rotate_camera(event.relative)
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F:
		_toggle_flashlight()

func _rotate_camera(relative: Vector2) -> void:
	rotate_y(-relative.x * mouse_sensitivity)
	camera_pitch = clamp(camera_pitch - relative.y * mouse_sensitivity, -0.85, 0.45)
	camera_pivot.rotation.x = camera_pitch

func _toggle_flashlight() -> void:
	flashlight.visible = not flashlight.visible

func _physics_process(delta: float) -> void:
	if mobile_hud == null:
		var huds := get_tree().get_nodes_in_group("mobile_hud")
		if not huds.is_empty():
			mobile_hud = huds[0]
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0

	var input_dir := Vector2.ZERO
	input_dir.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_dir.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	if Input.is_key_pressed(KEY_A):
		input_dir.x -= 1.0
	if Input.is_key_pressed(KEY_D):
		input_dir.x += 1.0
	if Input.is_key_pressed(KEY_W):
		input_dir.y -= 1.0
	if Input.is_key_pressed(KEY_S):
		input_dir.y += 1.0
	var sprinting := Input.is_key_pressed(KEY_SHIFT)
	var joypads := Input.get_connected_joypads()
	if not joypads.is_empty():
		var joy := joypads[0]
		var left_stick := Vector2(Input.get_joy_axis(joy, JOY_AXIS_LEFT_X), Input.get_joy_axis(joy, JOY_AXIS_LEFT_Y))
		if left_stick.length() > 0.16:
			input_dir += left_stick.limit_length(1.0)
		var right_stick := Vector2(Input.get_joy_axis(joy, JOY_AXIS_RIGHT_X), Input.get_joy_axis(joy, JOY_AXIS_RIGHT_Y))
		if right_stick.length() > 0.16:
			_rotate_camera(right_stick * 18.0)
		sprinting = sprinting or Input.is_joy_button_pressed(joy, JOY_BUTTON_LEFT_SHOULDER)
		var light_pressed := Input.is_joy_button_pressed(joy, JOY_BUTTON_Y)
		if light_pressed and not controller_flashlight_was_pressed:
			_toggle_flashlight()
		controller_flashlight_was_pressed = light_pressed
	if mobile_hud != null:
		input_dir += mobile_hud.get_move_vector()
		sprinting = sprinting or mobile_hud.is_sprinting()
		if mobile_hud.consume_flashlight_toggle():
			_toggle_flashlight()
	input_dir = input_dir.limit_length(1.0)

	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	var speed := sprint_speed if sprinting else walk_speed
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	move_and_slide()

func _make_body() -> void:
	# Colisao humana e modelo visual simples do Erick visto em terceira pessoa.
	var collision := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.34
	capsule.height = 1.78
	collision.shape = capsule
	collision.position.y = 0.89
	add_child(collision)

	var jacket := StandardMaterial3D.new()
	jacket.albedo_color = Color(0.105, 0.13, 0.15)
	jacket.roughness = 0.92
	var pants := StandardMaterial3D.new()
	pants.albedo_color = Color(0.075, 0.09, 0.12)
	pants.roughness = 0.95
	var skin := StandardMaterial3D.new()
	skin.albedo_color = Color(0.43, 0.30, 0.23)
	skin.roughness = 0.9
	var hair_mat := StandardMaterial3D.new()
	hair_mat.albedo_color = Color(0.025, 0.022, 0.02)
	hair_mat.roughness = 1.0
	var shoes := StandardMaterial3D.new()
	shoes.albedo_color = Color(0.025, 0.028, 0.03)
	shoes.roughness = 0.95

	# Tronco e quadril.
	var torso := MeshInstance3D.new()
	var torso_mesh := CapsuleMesh.new()
	torso_mesh.radius = 0.29
	torso_mesh.height = 0.88
	torso.mesh = torso_mesh
	torso.position = Vector3(0, 1.12, 0)
	torso.material_override = jacket
	add_child(torso)

	var hips := MeshInstance3D.new()
	var hips_mesh := BoxMesh.new()
	hips_mesh.size = Vector3(0.48, 0.28, 0.30)
	hips.mesh = hips_mesh
	hips.position = Vector3(0, 0.66, 0)
	hips.material_override = pants
	add_child(hips)

	# Cabeca, pescoco e cabelo.
	var neck := MeshInstance3D.new()
	var neck_mesh := CylinderMesh.new()
	neck_mesh.top_radius = 0.095
	neck_mesh.bottom_radius = 0.11
	neck_mesh.height = 0.16
	neck.mesh = neck_mesh
	neck.position.y = 1.62
	neck.material_override = skin
	add_child(neck)

	var head := MeshInstance3D.new()
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.19
	head_mesh.height = 0.40
	head.mesh = head_mesh
	head.position = Vector3(0, 1.82, 0)
	head.material_override = skin
	add_child(head)

	var hair := MeshInstance3D.new()
	var hair_mesh := SphereMesh.new()
	hair_mesh.radius = 0.20
	hair_mesh.height = 0.22
	hair.mesh = hair_mesh
	hair.position = Vector3(0, 1.96, 0.015)
	hair.material_override = hair_mat
	add_child(hair)

	# Bracos e maos.
	for side in [-1.0, 1.0]:
		var arm := MeshInstance3D.new()
		var arm_mesh := CapsuleMesh.new()
		arm_mesh.radius = 0.095
		arm_mesh.height = 0.72
		arm.mesh = arm_mesh
		arm.position = Vector3(side * 0.36, 1.08, 0)
		arm.rotation.z = side * -0.10
		arm.material_override = jacket
		add_child(arm)

		var hand := MeshInstance3D.new()
		var hand_mesh := SphereMesh.new()
		hand_mesh.radius = 0.085
		hand_mesh.height = 0.16
		hand.mesh = hand_mesh
		hand.position = Vector3(side * 0.39, 0.68, -0.015)
		hand.material_override = skin
		add_child(hand)

	# Pernas e calcados, separados para a silhueta nao parecer uma capsula.
	for side in [-1.0, 1.0]:
		var leg := MeshInstance3D.new()
		var leg_mesh := CapsuleMesh.new()
		leg_mesh.radius = 0.13
		leg_mesh.height = 0.78
		leg.mesh = leg_mesh
		leg.position = Vector3(side * 0.15, 0.34, 0)
		leg.material_override = pants
		add_child(leg)

		var shoe := MeshInstance3D.new()
		var shoe_mesh := BoxMesh.new()
		shoe_mesh.size = Vector3(0.22, 0.12, 0.34)
		shoe.mesh = shoe_mesh
		shoe.position = Vector3(side * 0.15, 0.08, -0.045)
		shoe.material_override = shoes
		add_child(shoe)

func _make_camera() -> void:
	camera_pivot = Node3D.new()
	camera_pivot.position = Vector3(0, 1.55, 0)
	add_child(camera_pivot)
	camera = Camera3D.new()
	camera.position = Vector3(0.0, 0.22, 2.65)
	camera.current = true
	camera.fov = 68.0
	camera_pivot.add_child(camera)
	camera.look_at(camera_pivot.global_position + Vector3(0, 0, -5), Vector3.UP)

func _make_flashlight() -> void:
	flashlight = SpotLight3D.new()
	flashlight.position = Vector3(0.35, 1.35, -0.35)
	flashlight.rotation_degrees = Vector3(-5, 0, 0)
	flashlight.light_color = Color(0.78, 0.86, 1.0)
	flashlight.light_energy = 3.0
	flashlight.spot_range = 22.0
	flashlight.spot_angle = 28.0
	flashlight.shadow_enabled = true
	add_child(flashlight)
