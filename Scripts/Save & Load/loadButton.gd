extends Control # (Or Node2D / Node, matching your Main Menu root node)

@onready var file_dialog: FileDialog = $FileDialog

func _ready() -> void:
	file_dialog.access = FileDialog.ACCESS_USERDATA
	file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_dialog.filters = PackedStringArray(["*.json ; JSON Save Files"])


# Connect your Main Menu "Load Game" button's pressed() signal here
func _on_load_button_pressed() -> void:
	file_dialog.popup_centered(Vector2i(600, 400))


# Connect your FileDialog's file_selected(path: String) signal here
func _on_file_dialog_file_selected(path: String) -> void:
	SaveManager.load_game(path)
	# Optional: Change to your gameplay scene after loading
	get_tree().change_scene_to_file("res://main_map.tscn")
