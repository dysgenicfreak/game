extends EntityMachine

const MAX_WATER = 3

var is_outside = false
var grown = false
var last_watering_day = 0
var current_water = 0


func _ready() -> void :
	update_story_events()




func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	move_to( - 5 if is_outside else GameData.AREA_CODES.HOME, "HomeOutside")
	
	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")


func interaction():
	if is_grown():
		DialogueManager._start_dialogue("weed_pick")
	else:
		DialogueManager._start_dialogue("weed_water")
	





func water():



	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	if not pl.has_story_item(StoryItem.ID.WATERING_CAN):
		DialogueManager._start_dialogue("need_water_can")
		return
	
	if last_watering_day != Player.days:
		current_water += 1
		last_watering_day = Player.days
		
		if current_water >= MAX_WATER:
			DialogueManager._start_dialogue("weed_full_water")
	else:
		DialogueManager._start_dialogue("weed_watered_already")


func is_grown():
	return (last_watering_day != Player.days and (current_water >= MAX_WATER))






func save() -> Dictionary:
	var data = .save()
	data["is_outside"] = is_outside

	data["last_watering_day"] = last_watering_day
	data["current_water"] = current_water

	return data


func load(data: Dictionary):
	.load(data)
	is_outside = GameData.read_dict(data, "is_outside", false)

	last_watering_day = GameData.read_dict(data, "last_watering_day", 0)
	current_water = GameData.read_dict(data, "current_water", 0)
	

