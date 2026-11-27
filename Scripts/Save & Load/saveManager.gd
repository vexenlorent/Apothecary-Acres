extends Node

var file_dialog: FileDialog
var is_saving: bool = true
var selected_file_path: String = "user://saveGame.json"

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	file_dialog = FileDialog.new()
	file_dialog.process_mode = Node.PROCESS_MODE_ALWAYS
	file_dialog.access = FileDialog.ACCESS_USERDATA
	file_dialog.current_dir = "user://"
	file_dialog.mode_overrides_title = false
	file_dialog.filters = PackedStringArray(["*.json ; JSON Save Files"])
	file_dialog.file_selected.connect(_on_file_dialog_file_selected)
	add_child(file_dialog)
	file_dialog.always_on_top = true

# --- OPEN SAVE POPUP (Lets the player type a file name) ---
func open_save_dialog() -> void:
	is_saving = true
	file_dialog.file_mode = FileDialog.FILE_MODE_SAVE_FILE
	file_dialog.title = "Save Game As..."
	file_dialog.current_file = selected_file_path.get_file()
	file_dialog.invalidate()
	file_dialog.popup_centered(Vector2i(600, 400))
	file_dialog.always_on_top = true

# --- OPEN LOAD POPUP (Lets the player pick an existing file) ---
func open_load_dialog() -> void:
	is_saving = false
	file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_dialog.title = "Load Save File"
	file_dialog.current_file = ""
	file_dialog.invalidate()
	file_dialog.popup_centered(Vector2i(600, 400))
	file_dialog.always_on_top = true

# --- RUNS AUTOMATICALLY WHEN THE PLAYER CLICKS SAVE OR OPEN IN THE DIALOG ---
func _on_file_dialog_file_selected(path: String) -> void:
	if is_saving:
		# Ensure the file ends with .json even if the user didn't type the extension
		if path.get_extension().to_lower() != "json":
			path += ".json"
		save_game(path)
	else:
		load_game(path)


# --- SAVE FUNCTION (JSON) ---
func save_game(save_path: String = "") -> bool:
	if save_path.is_empty():
		save_path = selected_file_path

	if save_path.get_extension().to_lower() != "json":
		save_path += ".json"

	var base_dir: String = save_path.get_base_dir()
	if not base_dir.is_empty() and not DirAccess.dir_exists_absolute(base_dir):
		var dir_err: Error = DirAccess.make_dir_recursive_absolute(base_dir)
		if dir_err != OK:
			push_error("Could not create save directory '%s'. Error code: %d" % [base_dir, dir_err])
			return false

	var json_save_data: String = JSON.stringify(VariableTable.game_data, "\t")
	if json_save_data.is_empty():
		push_error("Failed to serialize VariableTable.game_data to JSON.")
		return false

	var file := FileAccess.open(save_path, FileAccess.WRITE)
	if file == null:
		push_error("Could not create save file '%s'. Error code: %d" % [save_path, FileAccess.get_open_error()])
		return false

	file.store_string(json_save_data)
	file.close()

	selected_file_path = save_path
	print("Successfully saved JSON to: ", save_path)
	return true


# --- LOAD FUNCTION (JSON) ---
func load_game(save_path: String = "") -> bool:
	if save_path.is_empty():
		save_path = selected_file_path

	if not FileAccess.file_exists(save_path):
		push_warning("No save file found at: %s" % save_path)
		return false

	var file := FileAccess.open(save_path, FileAccess.READ)
	if file == null:
		push_error("Could not open save file '%s'. Error code: %d" % [save_path, FileAccess.get_open_error()])
		return false

	var json_string: String = file.get_as_text()
	file.close()

	var json := JSON.new()
	var parse_err: Error = json.parse(json_string)
	if parse_err != OK:
		push_error("JSON Parse Error: %s on line %d" % [json.get_error_message(), json.get_error_line()])
		return false

	if typeof(json.data) == TYPE_DICTIONARY:
		selected_file_path = save_path
		VariableTable.game_data = json.data
		print("Data successfully loaded into VariableTable: ", VariableTable.game_data)
		return true
	else:
		push_error("Save file JSON did not contain a valid Dictionary.")
		return false
