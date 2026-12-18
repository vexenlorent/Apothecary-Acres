# displayDay.gd
extends Label

func _process(delta: float) -> void:
	var total_minutes: int = VariableTable.game_data.get("time", 0)
	
	# Divide by 60 to get whole hours (e.g., 130 / 60 = 2)
	var hours: int = total_minutes / 60
	
	# Modulo 60 gets the leftover minutes (e.g., 130 % 60 = 10)
	var minutes: int = total_minutes % 60
	
	# %02d forces minutes to always be 2 digits (e.g., 0 becomes "00")
	text = "%d:%02d" % [hours, minutes]
