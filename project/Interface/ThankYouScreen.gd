extends CenterContainer



func _on_BackToMainMenu_pressed() -> void :
	GameData.emit_signal("transition_scene", "res://Scenes/MainMenu/MainMenu.tscn")
