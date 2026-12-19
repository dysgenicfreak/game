extends "res://Scripts/Classes/LocationManager.gd"


func _ready():
	_update_floor2_button()
	if not GameData.is_connected("update_time", self, "_update_floor2_button"):
		GameData.connect("update_time", self, "_update_floor2_button")


func _update_floor2_button():
	var manager = GameData.get_area_manager("gnh")
	var button = get_node("CenterContainer/VBoxContainer/Floor 2A")
	button.disabled = not Player.sandbox_mode and (manager == null or manager.player_ranking < 1)


func _on_Floor_1_pressed() -> void :
	request_scene_change("GNHEntrance")


func _on_Floor_2_pressed() -> void :
	request_scene_change("GNHFloor1")


func _on_Floor_2A_pressed() -> void :
	if not Player.sandbox_mode:
		var manager = GameData.get_area_manager("gnh")
		if manager == null or manager.player_ranking < 1:
			return
	request_scene_change("GNHFloor2")


func _on_Floor_3_pressed() -> void :
	request_scene_change("GNHVIPFloor")
