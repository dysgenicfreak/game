extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - Casual day
	Matt is at the studio at work time and no where in down time
"""
var story0_naked_picture_taken = false


func _ready() -> void :
	update_story_events()



func update_story_events():
	"""
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	if current_story_index == 0:
		
		var studio_manager = GameData.get_area_manager("photo_studio")
		if studio_manager == null:
			move_to( - 5, "")
			printerr("Photo studio manager is null")
			return
		if studio_manager.is_open():
			move_to(GameData.AREA_CODES.PHOTO_STUDIO, "PhotoStudioEntrance")
		else:
			move_to( - 5, "")

	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")


func interaction():
	"""
		This function is called when we interact with the characters' pawn
	"""
	if current_story_index == 0:
		check_story0_variables()
		DialogueManager._start_dialogue("matt_interaction_0")
		pass
	


func take_picture():
	if not should_take_a_picture():
		DialogueManager._start_dialogue("backdrop_useless")
		return
	
	
	if Player.money < 250:
		DialogueManager._start_dialogue("backdrop_no_money")
		return
	
	
	
	if current_story_index == 0:
		if not Player.my_outfit_bag.is_naked():
			DialogueManager._start_dialogue("backdrop_not_naked")
			return
	
	
	
	
	if current_story_index == 0:
		if not story0_naked_picture_taken:
			DialogueManager._start_dialogue("taking_naked_picture")





func should_take_a_picture():
	
	if current_story_index == 0:
		if not story0_naked_picture_taken:
			return true
		
		return false


func check_story0_variables():
	Dialogic.set_variable("naked_pic_taken", 1 if story0_naked_picture_taken else 0)
	pass

func start_boob_fuck():
	GameData.sex_scene_player().start_sex_scene(SexScene.ID.STORY_MATT_BOOB_FUCK)


func after_boob_fuck():
	Player.money -= 150
	story0_naked_picture_taken = true
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	pl.complete_task(Tasks.IDS.NAKED_PICTURE)
	Player.move_to( - 1, "City1")
	
	GameData.emit_signal("update_counters")
	GameData.save_game()






func save() -> Dictionary:
	var data = .save()
	data["story0_naked_picture_taken"] = story0_naked_picture_taken
	return data


func load(data: Dictionary):
	.load(data)
	story0_naked_picture_taken = GameData.read_dict(data, "story0_naked_picture_taken", false)

