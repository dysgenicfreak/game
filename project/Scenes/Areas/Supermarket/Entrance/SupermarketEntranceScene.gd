extends "res://Scripts/Classes/LocationManager.gd"


func _ready() -> void :
	button_nodes = {
		"supermarket_manager": "illuminator/ButtonsContainer/ManagerButton", 
	}
	show_entities()
	
	
	var manager = get_manager()
	if manager == null:
		return
	if not manager.is_open():
		DialogueManager._start_dialogue("supermarket_closed")

func _on_ExitButton_pressed() -> void :
	
	request_area_change( - 1)



func _on_WorkButton_pressed() -> void :
	if not get_manager().is_open():
		DialogueManager._start_dialogue("supermarket_closed")
		return
	
	if get_manager().worked_today:
		DialogueManager._start_dialogue("supermarket_shift_completed")
		return
	
	if Player.energy < 1:
		DialogueManager._start_dialogue("not_enough_energy")
		return
	
	var eligible = true




	if eligible:
		var pl = GameData.get_entity("player")
		if pl != null:
			if pl.has_effect(Effects.ID.TIRED):
				pl.inc_happiness( - 10)
		request_scene_change("SupermarketShift")
	else:
		DialogueManager._start_dialogue("supermarket_work_without_outfit")



func _on_Manager_pressed() -> void :
	pass



func _on_BuyButton_pressed() -> void :
	if not get_manager().is_open():
		DialogueManager._start_dialogue("supermarket_closed")
		return
	request_scene_change("SupermarketShop")
