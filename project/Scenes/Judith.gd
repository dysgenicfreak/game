extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - cassual day
"""


func _ready() -> void :
	character_tasks = [
		{
			"id": "task1", 
			"hint": "Split weed money with her X3", 
			"type_hint": "Story progress", 
			"type": "story", 
			"done": false, 
			"known": false, 
		}, 




	]
	update_story_events()



func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	
	if current_story_index == 0:
		
		var cr = GameData.get_entity("christy")
		if cr.deals_done >= 1:
			if not Player.time_in_range(2, 20):
				move_to(GameData.AREA_CODES.BAR, "BarOutside")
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
		pass
























func save() -> Dictionary:
	var data = .save()


	return data


func load(data: Dictionary):
	.load(data)















