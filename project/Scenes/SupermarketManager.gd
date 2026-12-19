extends EntityMachine


""" Story Explanations [depending on current_story index]
0 - Nothing happens
	The manager is working during work hours
"""



func _ready() -> void :
	update_story_events()



func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	match current_story_index:
		0:
			
			var sup_manager = GameData.get_area_manager("supermarket")
			if sup_manager == null:
				move_to( - 5, "")
				printerr("Supermarkett manager is null")
				return
			if sup_manager.is_open():
				move_to(GameData.AREA_CODES.SUPERMARKET, "SupermarketEntrance")
			else:
				move_to( - 5, "")
		_:
			if Player.time >= 7.0 and Player.time <= 22.0:
				move_to( - 5, "SupermarketEntrance")
			else:
				move_to( - 5, "")
	
	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")


func interaction():
	"""
		This function is called when we interact with the characters' pawn
	"""
	match current_story_index:
		0:
			pass
		_:
			pass





func save() -> Dictionary:
	var data = .save()
	
	return data


func load(data: Dictionary):
	.load(data)

