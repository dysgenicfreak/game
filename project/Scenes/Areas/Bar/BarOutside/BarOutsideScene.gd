extends "res://Scripts/Classes/LocationManager.gd"


func _ready():
	button_nodes = {
		"christy": "BarOutsideBG/BG/ButtonsContainers/ChristyButton", 
		"judith": "BarOutsideBG/BG/ButtonsContainers/JudithButton", 
	}
	show_entities()
	

func _on_BarDoor_pressed():
	request_scene_change("BarEntrance")


func _on_DetailedActionButton_pressed():
	request_area_change( - 1)


func _on_ChristyButton_pressed():
	var chr = GameData.get_entity("christy")
	
	if chr != null:
		chr.interaction()
