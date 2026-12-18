extends Label

func _process(delta):
	text = "Coins: " + str(int(VariableTable.game_data["coins"]))
