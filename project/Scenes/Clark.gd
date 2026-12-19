extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - cassual day
	Clark is at the gym , pre 8 he is at upgrade mode
"""

const PRIVATE_LESSON_TIME = 18
const TUTORING_PRICE = 250
var tutoring_purchased = false



func _ready() -> void :
	update_story_events()



func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	
	if current_story_index == 0:
		var manager = GameData.get_area_manager("gym")
		if manager != null:
			if manager.is_open():
				move_to(GameData.AREA_CODES.GYM, "GymEntrance")
				var action = "idle" if ( not is_private_training()) else "idle_shirtless"
				set_action(action)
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
	print(current_story_index)
	if current_story_index == 0:
		var pt = tutoring_purchased
		Dialogic.set_variable("TUTORING_PURCHASED", "1" if pt else "0")
		DialogueManager._start_dialogue("clark_interaction_0")

func is_private_training():
	return tutoring_purchased and (Player.time >= PRIVATE_LESSON_TIME)


func purchase_tutoring():
	if Player.money >= TUTORING_PRICE:
		Player.money -= TUTORING_PRICE
		tutoring_purchased = true
		GameData.save_game()
		GameData.emit_signal("update_counters")
		DialogueManager._start_dialogue("private_lessone_purchased")
		GameData.emit_signal("update_time")
	else:
		DialogueManager._start_dialogue("private_lessons_no_money")

func start_private_lessons():
	if not is_private_training():
		return
	
	Player.move_to(GameData.AREA_CODES.GYM, "GymPrivateLessons")













func save() -> Dictionary:
	var data = .save()
	data["tutoring_purchased"] = tutoring_purchased
	return data


func load(data: Dictionary):
	.load(data)
	tutoring_purchased = GameData.read_dict(data, "tutoring_purchased", false)


