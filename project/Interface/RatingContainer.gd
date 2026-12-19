extends HBoxContainer

func _ready() -> void :
	GameData.connect("update_counters", self, "update_rating")
	
	update_rating()
	

func update_rating():
	
	find_node("RatingLabel").text = "Rating : " + str(Player.rating)
	find_node("RatingMeter").value = Player.rating
