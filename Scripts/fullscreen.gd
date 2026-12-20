extends CheckButton

@onready var fullscreen_toggle: CheckButton = $FullscreenToggle

func _ready() -> void:
	var mode := DisplayServer.window_get_mode()
	fullscreen_toggle.button_pressed = (
		mode == DisplayServer.WINDOW_MODE_FULLSCREEN
		or mode == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
	)

func _on_pressed(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
