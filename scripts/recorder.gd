extends Area3D

var player_near := false
var message_label: Label3D
var already_played := false

func _ready() -> void:
	monitoring = true
	var shape_node := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = 2.7
	shape_node.shape = sphere
	add_child(shape_node)
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	message_label = Label3D.new()
	message_label.text = "GRAVADOR\nAproxime-se"
	message_label.position = Vector3(0, 1.35, 0)
	message_label.font_size = 28
	message_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	add_child(message_label)

func _process(_delta: float) -> void:
	if player_near and Input.is_key_just_pressed(KEY_E):
		interact()

func interact() -> void:
	if not player_near or already_played:
		return
	already_played = true
	message_label.text = "GRAVACAO\n'...nao deixem a frequencia abrir...'"
	message_label.modulate = Color(0.65, 0.9, 0.85)
	var light := OmniLight3D.new()
	light.light_color = Color(0.25, 0.75, 0.8)
	light.light_energy = 1.3
	light.omni_range = 5.0
	add_child(light)

func _on_body_entered(body: Node3D) -> void:
	if body.name == "Erick":
		player_near = true
		if not already_played:
			message_label.text = "GRAVADOR\nPressione E para ouvir"

func _on_body_exited(body: Node3D) -> void:
	if body.name == "Erick":
		player_near = false
		if not already_played:
			message_label.text = "GRAVADOR"
