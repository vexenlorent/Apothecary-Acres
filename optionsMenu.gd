extends CanvasLayer

# Add the file paths of any scenes where the pause menu should NOT open
@export var excluded_scenes: Array[String] = [
	"res://player_creator.tscn",
	"res://title_screen.tscn"
]

func _ready() -> void:
	# Keep a high layer so it renders above your game UI and HUDs
	layer = 100
	hide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("options"):
		toggle_menu()
		get_viewport().set_input_as_handled()

func is_scene_allowed() -> bool:
	var current_scene = get_tree().current_scene
	if current_scene == null:
		return false
	return not (current_scene.scene_file_path in excluded_scenes)

func open_menu() -> void:
	if not is_scene_allowed() or visible:
		return
	show()

func close_menu() -> void:
	hide()

func toggle_menu() -> void:
	if visible:
		close_menu()
	else:
		open_menu()

func _on_resume_button_pressed() -> void:
	close_menu()

func _on_quit_menu_button_pressed() -> void:
	close_menu()
	get_tree().quit()
