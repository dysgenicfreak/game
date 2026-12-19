extends "res://Scripts/Classes/LocationManager.gd"



func _on_DoorButton_pressed() -> void :
	request_scene_change("Upstairs")
	


func _on_DeskButton_pressed() -> void :
	DialogueManager._start_dialogue("DeskInteraction")


func _on_ClosetButton_pressed() -> void :
	request_scene_change("RoomCloset")
	


func _on_BedButton_pressed() -> void :
	DialogueManager._start_dialogue("BedInteraction")
	
