extends Control

var joystick_touch := -1
var sprint_touch := -1
var look_touch := -1
var joystick_origin := Vector2.ZERO
var joystick_current := Vector2.ZERO
var look_previous := Vector2.ZERO
var flashlight_requested := false
var sprint_pressed := false
var joystick_radius := 76.0

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	z_index = 20

func _input(event: InputEvent) -> void:
	var screen := get_viewport_rect().size
	if event is InputEventScreenTouch:
		if event.pressed:
			if event.position.x < screen.x * 0.46 and event.position.y > screen.y * 0.45 and joystick_touch == -1:
				joystick_touch = event.index
				joystick_origin = event.position
				joystick_current = event.position
				queue_redraw()
			elif event.position.x > screen.x * 0.72 and event.position.y > screen.y * 0.72 and sprint_touch == -1:
				sprint_touch = event.index
				sprint_pressed = true
				queue_redraw()
			elif event.position.x > screen.x * 0.76 and event.position.y < screen.y * 0.48:
				flashlight_requested = true
		else:
			if event.index == joystick_touch:
				joystick_touch = -1
				joystick_current = Vector2.ZERO
				queue_redraw()
			if event.index == sprint_touch:
				sprint_touch = -1
				sprint_pressed = false
				queue_redraw()
	elif event is InputEventScreenDrag and event.index == joystick_touch:
		joystick_current = event.position
		queue_redraw()

func get_move_vector() -> Vector2:
	if joystick_touch == -1:
		return Vector2.ZERO
	var delta := joystick_current - joystick_origin
	var limited := delta.limit_length(joystick_radius) / joystick_radius
	return Vector2(limited.x, limited.y)

func is_sprinting() -> bool:
	return sprint_pressed

func consume_flashlight_toggle() -> bool:
	if flashlight_requested:
		flashlight_requested = false
		return true
	return false

func _draw() -> void:
	if not OS.has_feature("mobile"):
		return
	var screen := get_viewport_rect().size
	var base := Vector2(112, screen.y - 120)
	if joystick_touch != -1:
		base = joystick_origin
	draw_circle(base, joystick_radius, Color(0.05, 0.07, 0.09, 0.30))
	draw_arc(base, joystick_radius, 0, TAU, 48, Color(0.8, 0.85, 0.9, 0.55), 3.0)
	var knob := joystick_current if joystick_touch != -1 else base
	draw_circle(knob, 30, Color(0.72, 0.78, 0.84, 0.48))
	var sprint_center := Vector2(screen.x - 105, screen.y - 105)
	draw_circle(sprint_center, 48, Color(0.45, 0.12, 0.10, 0.55 if sprint_pressed else 0.30))
	draw_arc(sprint_center, 48, 0, TAU, 40, Color(0.9, 0.75, 0.65, 0.65), 3.0)
	draw_string(ThemeDB.fallback_font, sprint_center + Vector2(-24, 6), "CORRER", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color.WHITE)
	var light_center := Vector2(screen.x - 90, 100)
	draw_circle(light_center, 42, Color(0.72, 0.72, 0.62, 0.32))
	draw_arc(light_center, 42, 0, TAU, 40, Color(0.9, 0.9, 0.8, 0.7), 3.0)
	draw_string(ThemeDB.fallback_font, light_center + Vector2(-29, 5), "LUZ", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE)
