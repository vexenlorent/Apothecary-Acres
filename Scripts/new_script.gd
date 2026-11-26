extends Control

@onready var line_edit: LineEdit = $LineEdit

var playerName: String = ""

func _ready() -> void:
	line_edit.text_submitted.connect(_on_line_edit_text_submitted)

func _on_line_edit_text_submitted(new_text: String) -> void:
	playerName = new_text
	print("Saved name: ", playerName)




func _on_pressed():
	pass # Replace with function body.
