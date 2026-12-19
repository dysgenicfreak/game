extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - having sex at the hotel
"""















func _ready() -> void :
	update_story_events()



func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	
	if current_story_index == 0:
		var lana = GameData.get_entity("lana")
		var first_met = not lana.first_meeting
		if first_met:
			move_to(GameData.AREA_CODES.GNH_HOTEL, "301", "fucking")
		else:
			move_to( - 5, "")
	elif current_story_index == 1:
		move_to( - 5, "")
		
	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")


func interaction():
	"""
		This function is called when we interact with the characters' pawn
	"""
	pass














func show_room_sex_1():
	CanvasGallery.get_node("GalleryScreen").unlock_scene(SexScene.ID.STORY_AURORA_01)
	SexScenes.start_sex_scene(SexScene.ID.STORY_AURORA_01)
	set_story_index(1)










func save() -> Dictionary:
	var data = .save()


	return data



func load(data: Dictionary):
	.load(data)


	
	











