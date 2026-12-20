extends CanvasLayer

var _previous_layer: CanvasLayer = null

func open_overlay(caller_layer: CanvasLayer = null) -> void:
	show()

func close_overlay() -> void:
	hide()
	
	if _previous_layer != null:
		_previous_layer.show()
		_previous_layer = null
