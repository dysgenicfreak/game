extends "res://Scripts/Classes/LocationManager.gd"


func _ready() -> void :
	button_nodes = {
	"landlord": "Illuminator/ButtonsCOntianer/CharactersButtons/LandlordButton", 
	"amber": "Illuminator/ButtonsCOntianer/CharactersButtons/AmberButton", 
	}
	
	
	GameData.connect("entity_updated", self, "show_entities")
	show_entities()


func _on_DoorButton_pressed() -> void :
	request_scene_change("HomeEntrance")


func _on_DetailedActionButton_pressed() -> void :
	request_area_change( - 1)


func _on_Landlord_pressed() -> void :
	
	var char_node = get_node(GameData.ENTITIES_PATHS["landlord"])
	if char_node != null:
		
		if char_node.has_method("interaction"):
			char_node.interaction()
		else:
			printerr("Could not find the method interact on the landlord")





func _on_AmberButton_pressed():
	
	var char_node = get_node(GameData.ENTITIES_PATHS["amber"])
	if char_node != null:
		
		if char_node.has_method("interaction"):
			char_node.interaction()
		else:
			printerr("Could not find the method interact on the amber button")



func _on_InteractiveButton_pressed():
	pass


func _on_WeedPlantButton_pressed():
	var w = GameData.get_entity("weed_plant") as EntityMachine
	if w == null:
		return
	
	w.interaction()
