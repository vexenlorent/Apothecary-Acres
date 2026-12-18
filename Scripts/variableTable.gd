extends Node

var game_data = {
	"player_name": "Lyssa",
	"level": 1,
	"coins": 0,
	"year": 1,
	"season": "Spring",
	"day": 1,
	"time" : 0,
	"energy" : 100
}

var elapsed_time: float = 0.0

func _ready() -> void:
	game_data["time"] = 360

func _process(delta) -> void:
	elapsed_time += delta
	if elapsed_time >= 7.0:
		elapsed_time -= 7.0  # Subtracting instead of resetting prevents timing drift
		game_data["time"] += 10
				
		# 1440 minutes = 24 hours (a full day)
		if game_data["time"] >= 1440:
			game_data["time"] -= 1440 # Resets to 0 while keeping any leftover minutes
			game_data["day"] += 1
			
			# Roll over after Day 28
			if game_data["day"] > 28:
				game_data["day"] = 1
				game_data["season"] += 1
				
				# Roll over after Season 4
				if game_data["season"] > 4:
					game_data["season"] = 1
					game_data["year"] += 1
