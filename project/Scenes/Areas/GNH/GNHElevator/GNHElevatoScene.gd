extends "res://Scripts/Classes/LocationManager.gd"


func _on_Floor_1_pressed() -> void :
	request_scene_change("GNHEntrance")


func _on_Floor_2_pressed() -> void :
	request_scene_change("GNHFloor1")


func _on_Floor_3_pressed() -> void :
	request_scene_change("GNHVIPFloor")
