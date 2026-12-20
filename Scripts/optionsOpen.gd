extends Button

# Walks 3 levels up: Button2 -> VBoxContainer -> PanelContainer -> CanvasLayer
@onready var parent_canvas: CanvasLayer = $"../.."

func _on_options_button_pressed() -> void:
	Options.open_overlay(parent_canvas)
