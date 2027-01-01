extends Node3D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const MOBILE_HUD_SCRIPT = preload("res://scripts/mobile_hud.gd")
const INTRO_SCRIPT = preload("res://scripts/intro_cutscene.gd")

func _ready() -> void:
	_build_environment()
	var apartment := Node3D.new()
	apartment.name = "ApartamentoErick"
	apartment.set_script(load("res://scripts/apartment.gd"))
	add_child(apartment)
	var player := CharacterBody3D.new()
	player.name = "Erick"
	player.set_script(PLAYER_SCRIPT)
	add_child(player)
	player.position = Vector3(2.2, 0.1, 2.2)
	player.process_mode = Node.PROCESS_MODE_DISABLED
	var hud := Control.new()
	hud.name = "MobileHUD"
	hud.set_script(MOBILE_HUD_SCRIPT)
	hud.add_to_group("mobile_hud")
	hud.visible = false
	add_child(hud)
	_add_label_hint()
	var intro := CanvasLayer.new()
	intro.name = "AberturaSonho"
	intro.set_script(INTRO_SCRIPT)
	intro.finished.connect(_finish_intro.bind(player, hud))
	add_child(intro)

func _build_environment() -> void:
	var world := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = Color(0.018, 0.028, 0.045)
	sky_material.sky_horizon_color = Color(0.12, 0.14, 0.16)
	sky_material.ground_bottom_color = Color(0.025, 0.03, 0.035)
	sky_material.ground_horizon_color = Color(0.10, 0.11, 0.12)
	sky.sky_material = sky_material
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.30, 0.34, 0.40)
	environment.ambient_light_energy = 0.35
	environment.fog_enabled = true
	environment.fog_light_color = Color(0.20, 0.23, 0.25)
	environment.fog_density = 0.018
	world.environment = environment
	add_child(world)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-42, -25, 0)
	sun.light_color = Color(0.48, 0.52, 0.58)
	sun.light_energy = 0.35
	sun.shadow_enabled = true
	add_child(sun)

func _build_town() -> void:
	_box("Chao", Vector3(0, -0.35, 0), Vector3(70, 0.5, 70), Color(0.12, 0.13, 0.13))
	_box("Rua", Vector3(0, -0.07, 0), Vector3(7, 0.08, 48), Color(0.075, 0.08, 0.085))
	_box("CalcadaEsquerda", Vector3(-5, -0.05, 0), Vector3(2.5, 0.12, 48), Color(0.20, 0.20, 0.18))
	_box("CalcadaDireita", Vector3(5, -0.05, 0), Vector3(2.5, 0.12, 48), Color(0.20, 0.20, 0.18))
	_building("Casa abandonada A", Vector3(-10, 2.0, -5), Vector3(8, 4, 9), Color(0.20, 0.19, 0.17))
	_building("Casa abandonada B", Vector3(10, 2.4, -13), Vector3(9, 4.8, 8), Color(0.16, 0.18, 0.18))
	_building("Mercado fechado", Vector3(-11, 2.6, -24), Vector3(10, 5.2, 9), Color(0.19, 0.17, 0.14))
	_building("Casa distante", Vector3(12, 2.1, 10), Vector3(8, 4.2, 8), Color(0.18, 0.18, 0.17))
	_box("Poste", Vector3(-4.2, 3.2, -8), Vector3(0.16, 6.4, 0.16), Color(0.08, 0.08, 0.075))
	var lamp := OmniLight3D.new()
	lamp.position = Vector3(-4.2, 5.9, -8)
	lamp.light_color = Color(0.75, 0.62, 0.40)
	lamp.light_energy = 1.0
	lamp.omni_range = 9.0
	add_child(lamp)

func _building(label: String, at: Vector3, dimensions: Vector3, tint: Color) -> void:
	_box(label, at, dimensions, tint)
	_box(label + "Telhado", at + Vector3(0, dimensions.y * 0.53, 0), Vector3(dimensions.x + 0.5, 0.25, dimensions.z + 0.5), Color(0.075, 0.07, 0.065))
	_box(label + "Porta", at + Vector3(0, -dimensions.y * 0.22, dimensions.z * 0.501), Vector3(1.1, 2.0, 0.08), Color(0.055, 0.045, 0.04))

func _box(label: String, at: Vector3, dimensions: Vector3, tint: Color) -> void:
	var body := StaticBody3D.new()
	body.name = label
	body.position = at
	var mesh := MeshInstance3D.new()
	var shape_mesh := BoxMesh.new()
	shape_mesh.size = dimensions
	mesh.mesh = shape_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = tint
	material.roughness = 0.95
	mesh.material_override = material
	body.add_child(mesh)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = dimensions
	collision.shape = shape
	body.add_child(collision)
	add_child(body)

func _add_label_hint() -> void:
	var label := Label3D.new()
	label.text = "VALE DAS CINZAS"
	label.position = Vector3(0, 3.0, -18)
	label.font_size = 42
	label.modulate = Color(0.72, 0.76, 0.78)
	add_child(label)

func _finish_intro(player: Node3D, hud: Control) -> void:
	var player_camera = player.get("camera")
	if player_camera is Camera3D:
		player_camera.current = true
	player.process_mode = Node.PROCESS_MODE_INHERIT
	hud.visible = true
