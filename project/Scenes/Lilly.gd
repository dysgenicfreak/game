extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - cassual day
	Lilly is at tthe bar ata  work time anad nowwhere during closes time
1 - Bar crowded and you can work here
"""
var first_meeting = true
var gave_you_100_bucks = false
var tv_fixed = false
var need_help = false




func _ready() -> void :
	character_tasks = [
		{
			"id": "task1", 
			"hint": "Fix the TV", 
			"type_hint": "Unlock new job", 
			"type": "job", 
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
		
		var bar_managere = GameData.get_area_manager("bar")
		if bar_managere == null:
			move_to( - 5, "")
			return
		if bar_managere.is_open():
			move_to(GameData.AREA_CODES.BAR, "BarEntrance")
		else:
			move_to( - 5, "")
	elif current_story_index == 1:
		
		var bar_managere = GameData.get_area_manager("bar")
		if bar_managere == null:
			move_to( - 5, "")
			return
		if bar_managere.is_open():
			move_to(GameData.AREA_CODES.BAR, "BarEntrance")
		else:
			move_to( - 5, "")
	
	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")

func interaction():
	"""
		This function is called when we interact with the characters' pawn
	"""
	
	if current_story_index == 0:
		if first_meeting:
			DialogueManager._start_dialogue("lillys_job_suggestion")
		else:
			check_dialogue_variables()
			DialogueManager._start_dialogue("lilly_interaction_0")
	if current_story_index == 1:
		DialogueManager._start_dialogue("lilly_interaction_1")

















func give_100_bucks():
	if gave_you_100_bucks:
		return
	Player.money += 100
	GameData.emit_signal("update_counters")
	gave_you_100_bucks = true
	Dialogic.set_variable("lilly_has_100_bucks", 0)
	GameData.save_game()


func end_first_meeting():
	
	first_meeting = false
	
	
	Player.my_area = 0
	Player.my_area_scene = "PlayersRoom"
	Player.next_day(8)
	Player.move_to_current_area()
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	pl.discover_area(1)
	pl.add_task(Tasks.IDS.CHECKING_GNH)
	pl.complete_task(Tasks.IDS.LILLY_MEETING)
	GameData.save_game()
	


func check_dialogue_variables():
	var manager = GameData.get_area_manager("bar")
	if manager == null:
		Dialogic.set_variable("lilly_accept_help", 0)
		return
	
	var accept = (Player.time >= 20.0) or (Player.time <= manager.close_time)
	Dialogic.set_variable("lilly_accept_help", 1 if accept else 0)
	
	
	Dialogic.set_variable("lilly_has_100_bucks", "0" if gave_you_100_bucks else "1")


func tv_quest():
	
	
	var task_known = character_tasks[0]["known"]
	var pl = GameData.get_entity("player")
	var has_item = pl.has_story_item(StoryItem.ID.BAR_TV_ANTENNA)
	if task_known and has_item:
		DialogueManager._start_dialogue("bar_tv_fixed")
	else:
		DialogueManager._start_dialogue("bar_tv_not_fixed")
		know_character_task("task1")


func fix_tv():
	var pl = GameData.get_entity("player")
	
	tv_fixed = true
	need_help = true
	
	complete_character_task("task1")
	
	
	pl.remove_story_item(StoryItem.ID.BAR_TV_ANTENNA)
	
	
	set_story_index(1)
	
	GameData.save_game()
	GameData.emit_signal("update_time")





func save() -> Dictionary:
	var data = .save()
	data["first_meeting"] = first_meeting
	data["gave_you_100_bucks"] = gave_you_100_bucks


	data["tv_fixed"] = tv_fixed
	data["need_help"] = need_help
	return data


func load(data: Dictionary):
	.load(data)
	first_meeting = GameData.read_dict(data, "first_meeting", true)
	gave_you_100_bucks = GameData.read_dict(data, "gave_you_100_bucks", false)


	tv_fixed = GameData.read_dict(data, "tv_fixed", false)
	need_help = GameData.read_dict(data, "need_help", false)

	
	









