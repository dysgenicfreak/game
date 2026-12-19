extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - cassual day
	Lana is at the hotel the whole day
"""
var first_meeting = true
var accepted_at_gnh = false
var time_passed_since_submission = 0


func _ready() -> void :
	update_story_events()



func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	
	if current_story_index == 0:
		move_to(GameData.AREA_CODES.GNH_HOTEL, "GNHEntrance")
	elif current_story_index == 1:
			pass
		

	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")

func interaction():
	"""
		This function is called when we interact with the characters' pawn
	"""
	if current_story_index == 0:
		if first_meeting:
			DialogueManager._start_dialogue("gnh_job_application")
		else:
			check_dialogue_variables()
			DialogueManager._start_dialogue("lana_interaction_0")
		
	elif current_story_index == 1:
		check_story1_vars()
		DialogueManager._start_dialogue("lana_interaction_1")
		







func end_first_meeting():
	
	first_meeting = false
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	pl.discover_area(10)
	pl.complete_task(Tasks.IDS.CHECKING_GNH)
	pl.add_task(Tasks.IDS.HOTEL_REGISTER)
	pl.add_task(Tasks.IDS.NAKED_PICTURE)
	GameData.save_game()
	GameData.emit_signal("update_time")


func registration_end():
	set_story_index(1)
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	pl.complete_task(Tasks.IDS.HOTEL_REGISTER)
	pl.discover_area(GameData.AREA_CODES.GYM)
	pl.discover_area(GameData.AREA_CODES.SEX_SHOP)
	GameData.save_game()
	pass


func check_dialogue_variables():
	var matt = GameData.get_entity("matt")
	Dialogic.set_variable("naked_pic_taken", 1 if matt.story0_naked_picture_taken else 0)
	

func check_story1_vars():
	Dialogic.set_variable("accepted_at_gnh", 1 if accepted_at_gnh else 0)


func _on_day_started():
	"""
	This function is used to accept hte player at the gnh after 8 am 
	"""
	if current_story_index >= 1:
		if not accepted_at_gnh:
			accepted_at_gnh = true
			var pl = GameData.get_entity("player")
			pl.recieve_message(PhoneMessage.IDS.GNH_ACCEPTANCE)
	if accepted_at_gnh:
		GameData.disconnect("update_time", self, "_on_time_updateed")
		return
	
		






func save() -> Dictionary:
	var data = .save()
	data["first_meeting"] = first_meeting
	data["accepted_at_gnh"] = accepted_at_gnh
	return data


func load(data: Dictionary):
	.load(data)
	first_meeting = GameData.read_dict(data, "first_meeting", true)
	accepted_at_gnh = GameData.read_dict(data, "accepted_at_gnh", true)
	
	if not accepted_at_gnh:
		if not (GameData.is_connected("day_started", self, "_on_day_started")):
			GameData.connect("day_started", self, "_on_day_started")

