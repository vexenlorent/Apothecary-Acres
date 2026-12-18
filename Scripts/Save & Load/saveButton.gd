extends Node # (Or extends Button, if attached directly to the Button node)

func _on_button_pressed() -> void:
	SaveManager.open_save_dialog()
	
