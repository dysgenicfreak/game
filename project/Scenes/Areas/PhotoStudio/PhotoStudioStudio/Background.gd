extends Node2D

export (Gradient) var light_gradient


func _ready() -> void :
	
	
	GameData.connect("update_time", self, "illuminate")
	illuminate()



func illuminate():
	var manager = GameData.get_area_manager("photo_studio")
	if manager == null:
		return
	
	if manager.is_open():
		modulate = Color(1, 1, 1, 1)
	else:
		modulate = (light_gradient as Gradient).interpolate(Player.time / 24.0)
