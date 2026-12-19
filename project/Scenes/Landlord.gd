extends EntityMachine


""" Story Explanations [depending on current_story index]
0 - Nothing happens
	The landlord is no where to be seen 
1 - Rent Payment
	After completing your first job the landlord will
	stay near your home to collect the rent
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
			move_to( - 5, "")
		1:
			move_to(GameData.AREA_CODES.HOME, "HomeOutside")
		
		_:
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
		1:
			DialogueManager._start_dialogue("rent_payment_start")
		_:
			pass


func end_rent_payment():
	
	current_story_index = 2
	update_story_events()
	
	var texture = load("res://Interface/CharactersIcons/LandlordIcon.png") as Texture
	GameData.get_notification_manager().add_label_notification("Landlord story updated", texture)
	
	
	for node in get_tree().get_nodes_in_group("location_manager"):
		if node.has_method("show_entities"):
			node.show_entities()
	
	
	Player.my_area = 0
	Player.my_area_scene = "PlayersRoom"
	Player.move_to_current_area()
	Player.time = 20
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	pl.discover_area(GameData.AREA_CODES.BAR)
	pl.recieve_message(PhoneMessage.IDS.LILLY_MEETING)
	pl.add_task(Tasks.IDS.LILLY_MEETING)
	GameData.save_game()
	GameData.emit_signal("update_time")





func save() -> Dictionary:
	var data = .save()
	
	return data


func load(data: Dictionary):
	.load(data)

