extends Area2D

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		do_action()

func do_action() -> void:
	DialogueManager.show_dialogue_balloon(load("res://Dialogue/test1.dialogue"), "start")
	VariableTable.game_data["coins"] += 1
