extends Node3D

# Blockout jogavel do apartamento de Erick. Geometria provisoria em escala real.
func _ready() -> void:
	_build_shell()
	_build_living_room()
	_build_bedroom()
	_build_bathroom()
	_build_visual_details()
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
	_build_entry_door()
	# Divisoria do quarto e do banheiro, com passagem central.
	_wall("DivisoriaQuartoA", Vector3(-3.7, 1.35, -1.7), Vector3(0.2, 2.7, 6.2))
	_wall("DivisoriaQuartoB", Vector3(-3.7, 1.35, 4.15), Vector3(0.2, 2.7, 1.5))
	_wall("ParedeBanheiroFundo", Vector3(3.7, 1.35, -3.0), Vector3(4.3, 2.7, 0.2))
	_wall("ParedeBanheiroLado", Vector3(1.6, 1.35, -1.8), Vector3(0.2, 2.7, 2.2))


func _build_entry_door() -> void:
	# Porta principal posicionada no vao da parede sul.
	var wood := _mat(Color(0.19, 0.105, 0.055))
	_box("BatentePortaEsquerdo", Vector3(0.05, 1.15, 4.78), Vector3(0.14, 2.3, 0.22), Color(0.10, 0.065, 0.04))
	_box("BatentePortaDireito", Vector3(1.55, 1.15, 4.78), Vector3(0.14, 2.3, 0.22), Color(0.10, 0.065, 0.04))
	_box("BatentePortaSuperior", Vector3(0.80, 2.30, 4.78), Vector3(1.64, 0.16, 0.22), Color(0.10, 0.065, 0.04))
	_box("PortaEntrada", Vector3(0.80, 1.10, 4.82), Vector3(1.36, 2.20, 0.10), Color(0.22, 0.12, 0.065))
	_box("FrisoPortaVerticalA", Vector3(0.48, 1.10, 4.755), Vector3(0.035, 1.88, 0.025), Color(0.12, 0.065, 0.035), false)
	_box("FrisoPortaVerticalB", Vector3(1.12, 1.10, 4.755), Vector3(0.035, 1.88, 0.025), Color(0.12, 0.065, 0.035), false)
	_box("MacanetaPorta", Vector3(1.32, 1.05, 4.68), Vector3(0.07, 0.07, 0.10), Color(0.55, 0.42, 0.18), false)

func _build_living_room() -> void:
	# Sala e cozinha compacta no centro/direita.
	# Sofa reposicionado para ficar de frente para a TV, que esta na parede leste.
	_furniture("SofaBase", Vector3(-0.35, 0.38, 1.05), Vector3(1.0, 0.55, 3.0), Color(0.12, 0.13, 0.14))
	_furniture("SofaEncosto", Vector3(-0.82, 0.95, 1.05), Vector3(0.22, 0.75, 3.0), Color(0.09, 0.10, 0.11))
	_furniture("SofaBracoA", Vector3(-0.35, 0.72, -0.43), Vector3(1.0, 0.48, 0.22), Color(0.10, 0.11, 0.12))
	_furniture("SofaBracoB", Vector3(-0.35, 0.72, 2.53), Vector3(1.0, 0.48, 0.22), Color(0.10, 0.11, 0.12))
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
	_box("Espelho", Vector3(2.2, 1.75, -4.02), Vector3(0.72, 0.85, 0.06), Color(0.32, 0.42, 0.45), false)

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


# Detalhes visuais leves para dar profundidade ao apartamento sem pesar no Android.
func _build_visual_details() -> void:
	# Rodapes e acabamento das paredes.
	var trim := Color(0.12, 0.095, 0.07)
	_box("RodapeNorte", Vector3(0, 0.10, -4.77), Vector3(11.6, 0.20, 0.06), trim, false)
	_box("RodapeOeste", Vector3(-5.77, 0.10, 0), Vector3(0.06, 0.20, 9.5), trim, false)
	_box("RodapeLeste", Vector3(5.77, 0.10, 0), Vector3(0.06, 0.20, 9.5), trim, false)
	_box("RodapeSulA", Vector3(-3.5, 0.10, 4.77), Vector3(4.6, 0.20, 0.06), trim, false)
	_box("RodapeSulB", Vector3(4.2, 0.10, 4.77), Vector3(3.2, 0.20, 0.06), trim, false)

	# Marcas discretas entre as tabuas do piso.
	for i in range(23):
		var x := -5.5 + float(i) * 0.5
		_box("JuntaPiso_%02d" % i, Vector3(x, 0.006, 0), Vector3(0.012, 0.008, 9.7), Color(0.105, 0.075, 0.052), false)

	# Sala: tapete, almofadas e pes do sofa/mesa.
	_box("TapeteSala", Vector3(-0.35, 0.018, 0.05), Vector3(3.5, 0.025, 2.25), Color(0.16, 0.15, 0.13), false)
	_box("AlmofadaSofaA", Vector3(-0.35, 0.73, 0.15), Vector3(0.62, 0.20, 0.72), Color(0.20, 0.19, 0.17), false)
	_box("AlmofadaSofaB", Vector3(-0.35, 0.73, 1.95), Vector3(0.62, 0.20, 0.72), Color(0.17, 0.18, 0.19), false)
	for x in [-0.72, 0.02]:
		for z in [-0.25, 2.35]:
			_box("PeSofa", Vector3(x, 0.16, z), Vector3(0.12, 0.32, 0.12), Color(0.055, 0.045, 0.035), false)
	for x in [-0.9, 0.3]:
		for z in [-0.82, -0.28]:
			_box("PeMesa", Vector3(x, 0.21, z), Vector3(0.07, 0.40, 0.07), Color(0.09, 0.06, 0.035), false)

	# Mesa de centro com alguns objetos reconheciveis.
	_box("LivroMesa", Vector3(-0.65, 0.51, -0.55), Vector3(0.38, 0.045, 0.28), Color(0.28, 0.12, 0.075), false)
	_box("LivroMesaPaginas", Vector3(-0.65, 0.535, -0.55), Vector3(0.34, 0.012, 0.25), Color(0.62, 0.57, 0.46), false)
	_box("ControleTV", Vector3(0.20, 0.51, -0.50), Vector3(0.16, 0.035, 0.07), Color(0.025, 0.028, 0.03), false)

	# Escrivaninha: monitor com base, teclado e papeis.
	_box("BaseMonitor", Vector3(-1.0, 1.12, -3.77), Vector3(0.32, 0.06, 0.22), Color(0.035, 0.04, 0.045), false)
	_box("Teclado", Vector3(-1.0, 0.86, -3.20), Vector3(0.72, 0.035, 0.24), Color(0.045, 0.05, 0.052), false)
	_box("PapeisMesa", Vector3(-0.25, 0.86, -3.65), Vector3(0.38, 0.018, 0.48), Color(0.58, 0.55, 0.47), false)
	_box("AbajurBase", Vector3(-1.72, 0.87, -3.88), Vector3(0.24, 0.05, 0.24), Color(0.07, 0.06, 0.045), false)
	_box("AbajurHaste", Vector3(-1.72, 1.10, -3.88), Vector3(0.045, 0.42, 0.045), Color(0.10, 0.085, 0.06), false)
	_box("AbajurCupula", Vector3(-1.72, 1.34, -3.88), Vector3(0.34, 0.18, 0.30), Color(0.48, 0.32, 0.16), false)

	# Quarto: manta dobrada, criado-mudo e luminaria.
	_box("MantaCama", Vector3(-4.8, 0.77, -1.65), Vector3(1.54, 0.07, 0.72), Color(0.30, 0.28, 0.25), false)
	_box("PuxadorGuardaRoupaA", Vector3(-5.0, 1.45, 1.25), Vector3(0.045, 0.18, 0.045), Color(0.42, 0.32, 0.16), false)
	_box("PuxadorGuardaRoupaB", Vector3(-5.0, 1.45, 2.15), Vector3(0.045, 0.18, 0.045), Color(0.42, 0.32, 0.16), false)
	_box("LivroCriado", Vector3(-4.7, 1.03, -4.1), Vector3(0.36, 0.06, 0.28), Color(0.25, 0.12, 0.08), false)

	# Banheiro: azulejos simples, toalha e metais.
	for i in range(5):
		var z := -4.45 + float(i) * 0.62
		_box("AzulejoLinha_%02d" % i, Vector3(1.72, 1.45, z), Vector3(0.025, 0.018, 0.025), Color(0.48, 0.50, 0.49), false)
	_box("ToalhaBanheiro", Vector3(2.95, 1.55, -4.72), Vector3(0.48, 0.62, 0.06), Color(0.34, 0.39, 0.40), false)
	_box("Torneira", Vector3(2.2, 1.02, -3.72), Vector3(0.10, 0.18, 0.10), Color(0.38, 0.40, 0.40), false)
	_box("MolduraEspelhoTopo", Vector3(2.2, 2.20, -4.06), Vector3(0.86, 0.07, 0.08), Color(0.12, 0.13, 0.13), false)
	_box("MolduraEspelhoBase", Vector3(2.2, 1.30, -4.06), Vector3(0.86, 0.07, 0.08), Color(0.12, 0.13, 0.13), false)
