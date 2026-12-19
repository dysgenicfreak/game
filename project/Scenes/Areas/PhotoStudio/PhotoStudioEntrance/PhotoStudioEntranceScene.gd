extends "res://Scripts/Classes/LocationManager.gd"

func _ready() -> void :
	button_nodes = {
		"matt": "Background/MattButton", 
	}
	show_entities()
	
	var manager = get_manager()
	if manager == null:
		return
	if not manager.is_open():
		DialogueManager._start_dialogue("photo_studio_closed")
	
	
	

func _on_ExitButton_pressed() -> void :
	request_area_change( - 1)


func _on_StudioDoorButton_pressed() -> void :
	request_scene_change("PhotoStudioStudio")


func _on_PrinterButton_pressed() -> void :
	pass


func _on_MattButton_pressed() -> void :
	var char_node = get_node(GameData.ENTITIES_PATHS["matt"])
	if char_node != null:
		
		if char_node.has_method("interaction"):
			char_node.interaction()
		else:
			printerr("Could not find the method interact on matt")



