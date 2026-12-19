extends CenterContainer



func _ready() -> void :
	find_node("ErrorMessage").text = " "


func _on_Button_pressed() -> void :
	
	GameData.save_game()
	if find_node("NameInput").text.length() >= 3:

		
		Player.character.name = find_node("NameInput").text
		GameData.save_game()
		GameData.emit_signal("transition_scene", "res://Scenes/Game.tscn")
	else:
		find_node("ErrorMessage").visible = true
		find_node("ErrorMessage").text = "The name must be at least 3 characters long"

