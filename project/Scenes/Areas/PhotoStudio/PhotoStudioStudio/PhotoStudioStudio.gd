extends "res://Scripts/Classes/LocationManager.gd"


func _on_BackdropButton_pressed() -> void :
	
	var studio = GameData.get_area_manager("photo_studio")
	if studio == null:
		return
		
	if not studio.is_open():
		DialogueManager._start_dialogue("photo_studio_closed")
		return
	
	
	var matt = GameData.get_entity("matt") as EntityMachine
	if matt == null:
		printerr("Entity is Null")
		print_debug("The Entiry of Matt is null")
		return
	
	matt.take_picture()
	



func _on_ChangingRoomButton_pressed() -> void :
	request_scene_change("PhotoStudioChangingRoom")


func _on_ExitButton_pressed() -> void :
	request_scene_change("PhotoStudioEntrance")
