extends CanvasLayer

var _previous_layer: CanvasLayer = null

func open_overlay(caller_layer: CanvasLayer = null) -> void:
	if caller_layer != null and caller_layer.visible:
		_previous_layer = caller_layer
		layer = caller_layer.layer + 1
		caller_layer.hide()
	else:
		_previous_layer = null
		layer = 10
	
	show()

func close_overlay() -> void:
	hide()
	
	if _previous_layer != null:
		_previous_layer.show()
		_previous_layer = null
