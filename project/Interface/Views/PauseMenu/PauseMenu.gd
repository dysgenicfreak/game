extends CanvasLayer


func _ready() -> void :
	find_node("TestingButton").visible = get_parent().has_node("Playtest")
	set("z", 900)
	pause()
	
	
	get_tree().paused = true


func pause():
	GameData.set_game_state(GameData.GAME_STATES.PAUSED)


func unpause():
	GameData.set_game_state(GameData.GAME_STATES.PLAYING)
	queue_free()
	get_tree().paused = false


func _on_ResumeButton_pressed() -> void :
	unpause()


func _on_MainMenuButton_pressed() -> void :
	GameData.save_game()
	
	get_tree().paused = false
	get_tree().change_scene("res://Scenes/MainMenu/MainMenu.tscn")


func _on_QuitButton_pressed() -> void :
	GameData.save_game()
	get_tree().quit()


func _on_SettingsButton_pressed() -> void :
	find_node("SettingsView").visible = true

func _on_TestingButton_pressed():
	var tools = get_parent().get_node("Playtest")
	unpause()
	tools.open_menu()
