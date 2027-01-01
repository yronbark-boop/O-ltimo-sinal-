extends CanvasLayer

signal finished

var shade: ColorRect
var caption: Label
var dream_stage: Node3D
var dream_camera: Camera3D

func _ready() -> void:
	layer = 100
	_build_screen()
	_build_dream_scene()
	_play_sequence()

func _build_screen() -> void:
	var screen := Control.new()
	screen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(screen)
	shade = ColorRect.new()
	shade.color = Color(0.005, 0.008, 0.015, 0.38)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	screen.add_child(shade)
	caption = Label.new()
	caption.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	caption.position = Vector2(-500, 105)
	caption.size = Vector2(1000, 150)
	caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caption.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	caption.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	caption.add_theme_font_size_override("font_size", 30)
	caption.add_theme_color_override("font_color", Color(0.88, 0.92, 0.94))
	screen.add_child(caption)

func _build_dream_scene() -> void:
	var player := get_parent().get_node_or_null("Erick")
	if player != null:
		var player_camera = player.get("camera")
		if player_camera is Camera3D:
			player_camera.current = false

	dream_stage = Node3D.new()
	dream_stage.name = "CenarioDoSonho"
	get_parent().add_child(dream_stage)

	var floor_mesh := MeshInstance3D.new()
	var floor := PlaneMesh.new()
	floor.size = Vector2(30, 30)
	floor_mesh.mesh = floor
	floor_mesh.position.y = -0.05
	var floor_mat := StandardMaterial3D.new()
	floor_mat.albedo_color = Color(0.012, 0.018, 0.025)
	floor_mat.roughness = 1.0
	floor_mesh.material_override = floor_mat
	dream_stage.add_child(floor_mesh)

	var back_light := OmniLight3D.new()
	back_light.position = Vector3(0, 3.0, -3.0)
	back_light.light_color = Color(0.20, 0.43, 0.52)
	back_light.light_energy = 1.8
	back_light.omni_range = 8.0
	dream_stage.add_child(back_light)

	var rim_light := SpotLight3D.new()
	rim_light.position = Vector3(-2.5, 3.5, 2.0)
	rim_light.look_at(Vector3(0, 1.1, -1.0), Vector3.UP)
	rim_light.light_color = Color(0.38, 0.52, 0.62)
	rim_light.light_energy = 2.2
	rim_light.spot_range = 9.0
	rim_light.spot_angle = 48.0
	dream_stage.add_child(rim_light)

	var helena := Node3D.new()
	helena.name = "Helena"
	helena.position = Vector3(0, 0, -1.2)
	dream_stage.add_child(helena)

	var dress := MeshInstance3D.new()
	var dress_mesh := CylinderMesh.new()
	dress_mesh.top_radius = 0.25
	dress_mesh.bottom_radius = 0.48
	dress_mesh.height = 1.35
	dress.mesh = dress_mesh
	dress.position.y = 0.78
	var dress_mat := StandardMaterial3D.new()
	dress_mat.albedo_color = Color(0.055, 0.075, 0.085)
	dress_mat.roughness = 0.95
	dress.material_override = dress_mat
	helena.add_child(dress)

	var neck := MeshInstance3D.new()
	var neck_mesh := CylinderMesh.new()
	neck_mesh.top_radius = 0.10
	neck_mesh.bottom_radius = 0.11
	neck_mesh.height = 0.20
	neck.mesh = neck_mesh
	neck.position.y = 1.52
	neck.material_override = dress_mat
	helena.add_child(neck)

	var head := MeshInstance3D.new()
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.25
	head_mesh.height = 0.5
	head.mesh = head_mesh
	head.position = Vector3(0, 1.83, 0)
	var skin := StandardMaterial3D.new()
	skin.albedo_color = Color(0.24, 0.27, 0.29)
	skin.roughness = 0.9
	head.material_override = skin
	helena.add_child(head)

	var hair := MeshInstance3D.new()
	var hair_mesh := SphereMesh.new()
	hair_mesh.radius = 0.27
	hair_mesh.height = 0.55
	hair.mesh = hair_mesh
	hair.position = Vector3(0, 1.93, 0.055)
	var hair_mat := StandardMaterial3D.new()
	hair_mat.albedo_color = Color(0.018, 0.022, 0.028)
	hair_mat.roughness = 1.0
	hair.material_override = hair_mat
	helena.add_child(hair)

	for side in [-1.0, 1.0]:
		var arm := MeshInstance3D.new()
		var arm_mesh := CapsuleMesh.new()
		arm_mesh.radius = 0.085
		arm_mesh.height = 0.78
		arm.mesh = arm_mesh
		arm.position = Vector3(side * 0.34, 1.05, 0)
		arm.rotation.z = side * -0.12
		arm.material_override = dress_mat
		helena.add_child(arm)

	dream_camera = Camera3D.new()
	dream_camera.position = Vector3(0.45, 2.0, 6.2)
	dream_camera.fov = 54.0
	dream_stage.add_child(dream_camera)
	dream_camera.look_at(Vector3(0, 1.1, -1.2), Vector3.UP)
	dream_camera.current = true

	var camera_tween := create_tween()
	camera_tween.tween_property(dream_camera, "position", Vector3(0.0, 1.85, 4.7), 11.0)
	camera_tween.set_trans(Tween.TRANS_SINE)
	camera_tween.set_ease(Tween.EASE_IN_OUT)
	var figure_tween := create_tween()
	figure_tween.set_loops()
	figure_tween.tween_property(helena, "position:y", 0.07, 2.4)
	figure_tween.tween_property(helena, "position:y", 0.0, 2.4)

func _show_line(value: String, duration: float) -> void:
	caption.text = value
	caption.modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(caption, "modulate:a", 1.0, 0.8)
	await tween.finished
	await get_tree().create_timer(duration).timeout
	var fade := create_tween()
	fade.tween_property(caption, "modulate:a", 0.0, 0.65)
	await fade.finished

func _play_sequence() -> void:
	await get_tree().create_timer(1.0).timeout
	await _show_line("UM ANO DEPOIS DO DESAPARECIMENTO DE HELENA...", 2.8)
	await get_tree().create_timer(0.8).timeout
	await _show_line("HELENA: Erick...", 2.2)
	await _show_line("HELENA: você precisa ir para Vale das Cinzas.", 3.4)
	await _show_line("ERICK: Helena? Espera!", 2.0)
	var dream_fade := create_tween()
	dream_fade.tween_property(shade, "color:a", 1.0, 1.0)
	await dream_fade.finished
	await get_tree().create_timer(0.6).timeout
	await _show_line("03:17", 2.2)
	await _show_line("O ÚLTIMO SINAL", 3.0)
	finished.emit()
	queue_free()
