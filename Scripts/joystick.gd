extends VirtualJoystick

func _ready() -> void:
	if not DisplayServer.is_touchscreen_available():
		visible = false
		# Or use joystick.queue_free() to remove it completely
