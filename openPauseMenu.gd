extends Node2D

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("options"):
		print("Escape detected! Current scene path: ", get_tree().current_scene.scene_file_path)
		PauseMenu.toggle_menu()
		get_viewport().set_input_as_handled()
