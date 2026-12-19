extends "res://Scripts/Classes/LocationManager.gd"

func _ready() -> void :
	button_nodes = {
	"lana": "Background/CharButtons/LanaButton", 
	}
	
	
	GameData.connect("entity_updated", self, "show_entities")
	show_entities()

func _on_ExitButton_pressed() -> void :
	request_area_change( - 1)


func _on_LanaButton_pressed() -> void :
	var char_node = get_node(GameData.ENTITIES_PATHS["lana"])
	if char_node != null:
		
		if char_node.has_method("interaction"):
			char_node.interaction()
		else:
			printerr("Could not find the method interact on lilly")


func _on_StairssButton_pressed() -> void :
	request_scene_change("GNHFloor1")


func _on_DinningButton_pressed() -> void :
	pass


func _on_ElevatorButton_pressed() -> void :
	request_scene_change("GNHElevator")
