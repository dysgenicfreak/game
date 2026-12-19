extends "res://Scripts/Classes/LocationManager.gd"


func _ready() -> void :
	
	pass



func _on_ExitButton_pressed() -> void :
	
	GameData.emit_signal("show_ui", true)
	request_scene_change("SupermarketEntrance")
