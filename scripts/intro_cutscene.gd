extends CanvasLayer

signal finished

var shade: ColorRect
var caption: Label

func _ready() -> void:
	layer = 100
	_build_screen()
	_play_sequence()

func _build_screen() -> void:
	var screen := Control.new()
	screen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(screen)
	shade = ColorRect.new()
	shade.color = Color(0.005, 0.008, 0.015, 1.0)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	screen.add_child(shade)
	caption = Label.new()
	caption.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	caption.position = Vector2(-500, 90)
	caption.size = Vector2(1000, 150)
	caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caption.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	caption.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	caption.add_theme_font_size_override("font_size", 30)
	caption.add_theme_color_override("font_color", Color(0.82, 0.88, 0.91))
	screen.add_child(caption)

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
	await get_tree().create_timer(1.2).timeout
	await _show_line("UM ANO DEPOIS DO DESAPARECIMENTO DE HELENA...", 2.8)
	await _show_line("Erick está sonhando.", 2.0)
	await _show_line("HELENA: Erick...", 2.0)
	await _show_line("HELENA: você precisa ir para Vale das Cinzas.", 3.2)
	await _show_line("Erick: Helena? Espera!", 2.0)
	await get_tree().create_timer(0.7).timeout
	shade.color = Color(0.0, 0.0, 0.0, 1.0)
	await _show_line("03:17", 2.2)
	await _show_line("O ÚLTIMO SINAL", 3.0)
	finished.emit()
	queue_free()
