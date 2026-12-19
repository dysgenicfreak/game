extends "res://Scripts/Classes/LocationManager.gd"

func _ready() -> void :
	button_nodes = {
		"lilly": "Illuminator/LillyButton/"
	}
	show_entities()
	
	
	
	var manager = get_manager()
	if manager == null:
		return
	if not manager.is_open():
		DialogueManager._start_dialogue("bar_closed")
	
	
func _on_ExitButton_pressed() -> void :
	
	request_scene_change("BarOutside")


func _on_LillyButton_pressed() -> void :
	
	var char_node = get_node(GameData.ENTITIES_PATHS["lilly"])
	if char_node != null:
		
		if char_node.has_method("interaction"):
			char_node.interaction()
		else:
			printerr("Could not find the method interact on lilly")



func _on_TvButton_pressed() -> void :
	
	pass


func _on_WorkButton_pressed():
	
	if get_manager() == null:
		return
	if get_manager().is_open():
		if get_manager().worked_today:
			DialogueManager._start_dialogue("bar_already_worked")
			return
		if Player.energy >= 6:
			Player.energy -= 6
			
			var pl = GameData.get_entity("player")
			if pl != null:
				if pl.has_effect(Effects.ID.TIRED):
					pl.inc_happiness( - 10)
			request_scene_change("BarMiniGame")
		else:
			DialogueManager._start_dialogue("bar_no_energy")
			pass
	else:
		DialogueManager._start_dialogue("bar_closed")
		pass
