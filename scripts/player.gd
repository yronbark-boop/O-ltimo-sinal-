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
	var collision := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.38
	capsule.height = 1.8
	collision.shape = capsule
	collision.position.y = 0.9
	add_child(collision)

	var visual := MeshInstance3D.new()
	var mesh := CapsuleMesh.new()
	mesh.radius = 0.38
	mesh.height = 1.8
	visual.mesh = mesh
	visual.position.y = 0.9
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.055, 0.065, 0.075)
	material.roughness = 0.88
	visual.material_override = material
	add_child(visual)

func _make_camera() -> void:
	camera_pivot = Node3D.new()
	camera_pivot.position = Vector3(0, 1.55, 0)
	add_child(camera_pivot)
	camera = Camera3D.new()
	camera.position = Vector3(0.65, 0.25, 1.8)
	camera.current = true
	camera.fov = 72.0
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
