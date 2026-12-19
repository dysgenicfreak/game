extends CenterContainer

signal back_button_pressed

var new_game: = true
var campaigns = []

func _ready() -> void :
	campaigns.append(find_node("SaveSlotContainer1"))
	campaigns.append(find_node("SaveSlotContainer2"))
	campaigns.append(find_node("SaveSlotContainer3"))
	
	find_node("OverwriteDialogueYN").visible = false


func load_campaign(index: int):
	GameData.load_index = index
	print(new_game)
	if new_game:
		Player.load_game(Player.new_game_data())
		DialogicSingleton.init(true)
		
		if campaigns[index].is_empty():
			GameData.save_game(true)

			GameData.emit_signal("transition_scene", "res://Scenes/CustomizationScreen/CustomizationScreen.tscn")
		else:
			find_node("OverwriteDialogueYN").visible = true
	else:
		if not campaigns[index].is_empty():
			GameData.load_game()
			
			GameData.emit_signal("transition_scene", "res://Scenes/Game.tscn")
		else:
			print_debug("no data to load")
	
	


func _on_SaveSlotContainer_slot_button_pressed(index) -> void :
	load_campaign(index)


func _on_SaveSlotContainer2_slot_button_pressed(index) -> void :
	load_campaign(index)


func _on_SaveSlotContainer3_slot_button_pressed(index) -> void :
	load_campaign(index)


func _on_Button_pressed() -> void :
	emit_signal("back_button_pressed")
	MusicManager.play_sfx("ui_close")


func _on_DialogueYN_no_button_pressed() -> void :
	pass


func _on_DialogueYN_ok_button_pressed() -> void :
	pass


func _on_OverwriteDialogueYN_no_button_pressed() -> void :
	find_node("OverwriteDialogueYN").visible = false


func _on_OverwriteDialogueYN_ok_button_pressed() -> void :
	find_node("OverwriteDialogueYN").visible = false
	GameData.save_game(true)
	GameData.load_game()

	GameData.emit_signal("transition_scene", "res://Scenes/CustomizationScreen/CustomizationScreen.tscn")
	
	
