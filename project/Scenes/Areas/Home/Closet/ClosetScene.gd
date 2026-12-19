extends "res://Scripts/Classes/LocationManager.gd"


func _ready() -> void :
	
	GameData.emit_signal("show_ui", false)
	
	$Outfit.custom_character = Player.character
	

func _on_DetailedActionButton_pressed() -> void :
	
	GameData.emit_signal("show_ui", true)
	request_scene_change("PlayersRoom")


func _on_Outfit_update_outfit() -> void :
	$PlayerPreview.render_character(Player.character)
