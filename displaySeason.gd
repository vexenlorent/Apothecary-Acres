extends Label

func _process(delta):
	text = "Year " + str(int(VariableTable.game_data["year"])) + " " + VariableTable.game_data["season"] + " " + str(int(VariableTable.game_data["day"]))
