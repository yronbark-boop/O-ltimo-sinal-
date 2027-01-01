extends Node3D

# Blockout jogavel do apartamento de Erick. Geometria provisoria em escala real.
func _ready() -> void:
	_build_shell()
	_build_living_room()
	_build_bedroom()
	_build_bathroom()
	_build_lighting()

func _mat(color: Color, roughness := 0.86) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = roughness
	return m

func _box(label: String, at: Vector3, size: Vector3, color: Color, solid := true) -> void:
	var root: Node3D = self
	var mesh_node := MeshInstance3D.new()
	mesh_node.name = label
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_node.mesh = mesh
	mesh_node.position = at
	mesh_node.material_override = _mat(color)
	root.add_child(mesh_node)
	if solid:
		var body := StaticBody3D.new()
		body.name = label + "Colisao"
		body.position = at
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		collision.shape = shape
		body.add_child(collision)
		root.add_child(body)

func _wall(label: String, at: Vector3, size: Vector3) -> void:
	_box(label, at, size, Color(0.34, 0.32, 0.29))

func _furniture(label: String, at: Vector3, size: Vector3, color: Color) -> void:
	_box(label, at, size, color)

func _build_shell() -> void:
	_box("PisoMadeira", Vector3(0, -0.12, 0), Vector3(12, 0.24, 10), Color(0.22, 0.16, 0.11))
	_box("Teto", Vector3(0, 3.05, 0), Vector3(12, 0.18, 10), Color(0.17, 0.17, 0.16), false)
	# Perimetro com abertura de entrada no lado sul.
	_wall("ParedeNorte", Vector3(0, 1.45, -4.9), Vector3(12, 2.9, 0.2))
	_wall("ParedeOeste", Vector3(-5.9, 1.45, 0), Vector3(0.2, 2.9, 10))
	_wall("ParedeLeste", Vector3(5.9, 1.45, 0), Vector3(0.2, 2.9, 10))
	_wall("ParedeSulEsquerda", Vector3(-3.5, 1.45, 4.9), Vector3(4.8, 2.9, 0.2))
	_wall("ParedeSulDireita", Vector3(4.2, 1.45, 4.9), Vector3(3.4, 2.9, 0.2))
	# Divisoria do quarto e do banheiro, com passagem central.
	_wall("DivisoriaQuartoA", Vector3(-3.7, 1.35, -1.7), Vector3(0.2, 2.7, 6.2))
	_wall("DivisoriaQuartoB", Vector3(-3.7, 1.35, 4.15), Vector3(0.2, 2.7, 1.5))
	_wall("ParedeBanheiroFundo", Vector3(3.7, 1.35, -3.0), Vector3(4.3, 2.7, 0.2))
	_wall("ParedeBanheiroLado", Vector3(1.6, 1.35, -1.8), Vector3(0.2, 2.7, 2.2))

func _build_living_room() -> void:
	# Sala e cozinha compacta no centro/direita.
	_furniture("SofaBase", Vector3(-0.4, 0.38, 1.15), Vector3(3.0, 0.55, 1.0), Color(0.12, 0.13, 0.14))
	_furniture("SofaEncosto", Vector3(-0.4, 0.95, 0.72), Vector3(3.0, 0.75, 0.22), Color(0.09, 0.10, 0.11))
	_furniture("MesaCentro", Vector3(-0.3, 0.42, -0.55), Vector3(1.5, 0.12, 0.8), Color(0.20, 0.13, 0.08))
	_furniture("RackTV", Vector3(3.8, 0.35, 1.1), Vector3(0.45, 0.7, 2.2), Color(0.12, 0.10, 0.08))
	_furniture("Televisao", Vector3(3.52, 1.35, 1.1), Vector3(0.12, 1.15, 1.85), Color(0.012, 0.016, 0.02))
	_furniture("BancadaCozinha", Vector3(4.5, 0.92, -2.8), Vector3(2.2, 0.18, 0.75), Color(0.28, 0.25, 0.20))
	_furniture("ArmarioCozinha", Vector3(4.55, 1.9, -4.1), Vector3(2.3, 1.0, 0.45), Color(0.18, 0.15, 0.11))
	_furniture("Geladeira", Vector3(5.0, 1.25, -1.8), Vector3(0.7, 2.4, 0.75), Color(0.48, 0.49, 0.47))
	# Escrivaninha de Erick.
	_furniture("Escrivaninha", Vector3(-1.0, 0.78, -3.65), Vector3(2.0, 0.12, 0.85), Color(0.20, 0.13, 0.08))
	_furniture("Gaveteiro", Vector3(-1.72, 0.38, -3.65), Vector3(0.48, 0.72, 0.72), Color(0.15, 0.11, 0.08))
	_furniture("Monitor", Vector3(-1.0, 1.45, -3.85), Vector3(1.0, 0.62, 0.09), Color(0.018, 0.022, 0.026))
	_furniture("Cadeira", Vector3(-1.0, 0.48, -2.75), Vector3(0.65, 0.9, 0.65), Color(0.07, 0.075, 0.08))

func _build_bedroom() -> void:
	_furniture("CamaBase", Vector3(-4.8, 0.35, -2.5), Vector3(1.65, 0.45, 2.6), Color(0.12, 0.11, 0.10))
	_furniture("Colchao", Vector3(-4.8, 0.64, -2.5), Vector3(1.58, 0.2, 2.5), Color(0.56, 0.53, 0.48))
	_furniture("Travesseiro", Vector3(-4.8, 0.79, -3.35), Vector3(1.1, 0.18, 0.48), Color(0.72, 0.69, 0.62))
	_furniture("GuardaRoupa", Vector3(-5.0, 1.35, 1.7), Vector3(1.35, 2.5, 0.8), Color(0.16, 0.11, 0.075))
	_furniture("CriadoMudo", Vector3(-4.7, 0.55, -4.1), Vector3(0.65, 0.9, 0.55), Color(0.18, 0.12, 0.08))

func _build_bathroom() -> void:
	_box("PisoBanheiro", Vector3(3.65, 0.015, -3.0), Vector3(4.2, 0.08, 3.5), Color(0.34, 0.35, 0.34), false)
	_furniture("BoxBanheiro", Vector3(4.75, 1.15, -3.8), Vector3(1.65, 2.3, 0.12), Color(0.30, 0.38, 0.40))
	_furniture("BaseChuveiro", Vector3(4.75, 0.12, -3.8), Vector3(1.75, 0.18, 1.55), Color(0.55, 0.55, 0.52))
	_furniture("PiaBanheiro", Vector3(2.2, 0.85, -3.9), Vector3(0.75, 0.18, 0.55), Color(0.68, 0.67, 0.62))
	_furniture("GabinetePia", Vector3(2.2, 0.42, -3.9), Vector3(0.7, 0.75, 0.5), Color(0.18, 0.15, 0.12))
	_furniture("VasoSanitario", Vector3(2.4, 0.32, -1.8), Vector3(0.55, 0.62, 0.8), Color(0.72, 0.72, 0.68))
	_furniture("Espelho", Vector3(2.2, 1.75, -4.02), Vector3(0.72, 0.85, 0.06), Color(0.32, 0.42, 0.45), false)

func _build_lighting() -> void:
	var ceiling := OmniLight3D.new()
	ceiling.position = Vector3(0, 2.65, 0)
	ceiling.light_color = Color(1.0, 0.82, 0.62)
	ceiling.light_energy = 0.65
	ceiling.omni_range = 10.0
	add_child(ceiling)
	var bathroom_light := OmniLight3D.new()
	bathroom_light.position = Vector3(3.7, 2.45, -3.0)
	bathroom_light.light_color = Color(0.72, 0.82, 0.9)
	bathroom_light.light_energy = 0.45
	bathroom_light.omni_range = 4.5
	add_child(bathroom_light)
