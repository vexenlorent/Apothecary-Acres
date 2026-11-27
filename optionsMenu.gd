extends CanvasLayer

func _ready() -> void:
	# Hide the menu when the game starts
	visible = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("options"):
		toggle_menu()
		# Prevent the input from triggering other gameplay actions
		get_viewport().set_input_as_handled()

func toggle_menu() -> void:
	visible = !visible
	# Pause or unpause the rest of the game tree
	get_tree().paused = visible

func _on_resume_button_pressed() -> void:
	toggle_menu()
