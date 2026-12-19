extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - cassual day
	Mandy is at sex shop during work hours
"""



func _ready() -> void :
	update_story_events()



func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	
	if current_story_index == 0:
		
		var manager = GameData.get_area_manager("sex_shop")
		if manager != null:
			if manager.is_open():
				move_to(GameData.AREA_CODES.SEX_SHOP, "SexShopEntrance")
			else:
				move_to( - 5, "")
		else:
			move_to( - 5, "")
		

	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")


func interaction():
	"""
		This function is called when we interact with the characters' pawn
	"""
	if current_story_index == 0:
		DialogueManager._start_dialogue("mandy_interaction_0")
		













func save() -> Dictionary:
	var data = .save()

	return data


func load(data: Dictionary):
	.load(data)



