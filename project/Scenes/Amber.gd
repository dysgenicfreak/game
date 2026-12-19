extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - New comver 
	if we are more than 4 days in . amber shows up at the house so we can welcome her 
1 - Casual day at the house
"""




func _ready() -> void :
	character_tasks = [
		{
			"id": "task1", 
			"hint": "Grow the plants", 
			"type_hint": "New side job", 
			"type": "job", 
			"done": false, 
			"known": false, 
		}, 
		{
			"id": "task2", 
			"hint": "Sell the weed for her", 
			"type_hint": "Story progress", 
			"type": "story", 
			"done": false, 
			"known": false, 
		}, 
		{
			"id": "task3", 
			"hint": "Sell some weed again", 
			"type_hint": "Story progress", 
			"type": "story", 
			"done": false, 
			"known": false, 
		}
	]
	update_story_events()



func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	
	if current_story_index == 0:
		var lnd = GameData.get_entity("landlord")
		var known = (lnd.current_story_index > 1)
		if Player.days >= 2 and Player.time >= 8 and known:
			move_to(GameData.AREA_CODES.HOME, "HomeOutside")
		else:
			move_to( - 5, "")
	elif current_story_index == 1 or current_story_index == 2:
		if Player.time_in_range(8, 9):
			move_to(GameData.AREA_CODES.HOME, "HomeBathroom")
		elif Player.time_in_range(9, 12):
			move_to(GameData.AREA_CODES.HOME, "HomeEntrance", "cleaning")
		elif Player.time_in_range(12, 22):
			move_to(GameData.AREA_CODES.HOME, "HomeAmberRoom")
		else:
			move_to(GameData.AREA_CODES.HOME, "HomeAmberRoom")
		
	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")


func interaction():
	"""
		This function is called when we interact with the characters' pawn
	"""
	if current_story_index == 0:
		DialogueManager._start_dialogue("amber_first_meeting")
	elif current_story_index == 1:
		DialogueManager._start_dialogue("amber_interaction_1")
		












func show_shower_scene():
	CanvasGallery.get_node("GalleryScreen").unlock_scene(SexScene.ID.STORY_AMBER_01)
	SexScenes.start_sex_scene(SexScene.ID.STORY_AMBER_01)



func end_first_meeting():
	set_story_index(1)
	
	var w = GameData.get_entity("weed_plant")
	w.is_outside = true
	know_character_task("task1")
	GameData.emit_signal("update_time")

func discover_weed():
	if current_story_index != 1:
		return
	complete_character_task("task1")
	DialogueManager._start_dialogue("amber_discover_weed")
	
func end_discover_weed():
	
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.add_story_item(StoryItem.ID.CANNABIS_SATIVA)
	set_story_index(2)
	know_character_task("task2")
	GameData.emit_signal("update_time")
	GameData.save_game()


func first_weed_deal():
		
	var cr = GameData.get_entity("christy")
	if cr.deals_done >= 1 and character_tasks[2]["known"] == false:
		DialogueManager._start_dialogue("amber_first_weed_deal")


func end_first_weed_deal():
	complete_character_task("task2")
	know_character_task("task3")





func save() -> Dictionary:
	var data = .save()


	return data



func load(data: Dictionary):
	.load(data)















