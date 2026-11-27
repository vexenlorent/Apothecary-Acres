extends Button

func _ready() -> void:
	if OS.has_feature("no_quit_button"):
		queue_free()

func _on_quit_button_pressed() -> void:
	get_tree().quit()
