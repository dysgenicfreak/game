extends EntityMachine

""" Story Explanations [depending on current_story index]
0 - cassual day - Deal Making after 20 PM 
"""
const WEED_PRICE = 200
const DEAL_PRICE = 50
var know_deals: = false
var deals_done = 0
var current_deal = null
var side_hustle_seen: = 0
var side_hustle_day: = - 1


func _ready() -> void :
	update_story_events()



func update_story_events():
	""" 
		This function is called every time the time updates (Via parent class)
		
		It will organize story events
	"""
	
	if current_story_index == 0:
		if not Player.time_in_range(2, 20):
			move_to(GameData.AREA_CODES.BAR, "BarOutside")
		else:
			move_to( - 5, "")
		

	
	emit_signal("entity_updated")
	GameData.emit_signal("entity_updated")


func interaction():
	"""
		This function is called when we interact with the characters' pawn
	"""
	if current_story_index == 0:
		
		
		check_vars_0()
		DialogueManager._start_dialogue("christy_interactoin_0")
		pass

func check_vars_0():
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	Dialogic.set_variable("HasWeed", "1" if pl.has_story_item(StoryItem.ID.CANNABIS_SATIVA) else "0")
	Dialogic.set_variable("KNOW_WEED", "1" if know_deals else "0")


func know_about_drugs():
	know_deals = true
	GameData.save_game()


func arrange_deal():
	if deals_done >= 1:
		DialogueManager._start_dialogue("drug_deal_lock")
		return
	
	var pl = GameData.get_entity("player")
	
	if not pl.has_story_item(StoryItem.ID.BAR_COASTER):
		DialogueManager._start_dialogue("drug_deal_no_coaster")
		return
	
	if current_deal != null:
		DialogueManager._start_dialogue("drug_deal_not_done")
		return
	
	
	if Player.money < DEAL_PRICE:
		DialogueManager._start_dialogue("drug_deal_no_money")
		return
	
	Player.money -= DEAL_PRICE
	
	
	
	var options = [GameData.AREA_CODES.GYM, 
					GameData.AREA_CODES.SEX_SHOP, 
					GameData.AREA_CODES.SUPERMARKET, 
					GameData.AREA_CODES.HOME, 
					GameData.AREA_CODES.GNH_HOTEL]
	var names = [
		"Gym", "Sex Shop", "Supermarket", "South Street", "Good Night hotel", 
	]
	
	var rnd_index = randi() % options.size()
	current_deal = options[rnd_index]
	
	
	Dialogic.set_variable("DEAL_LOCATION", names[rnd_index])
	
	DialogueManager._start_dialogue("drug_deal_arranged")
	pl.remove_story_item(StoryItem.ID.BAR_COASTER)
	
	GameData.save_game()


func complete_deal():
	var pl = GameData.get_entity("player")
	if not pl.has_story_item(StoryItem.ID.CANNABIS_SATIVA):
		DialogueManager._start_dialogue("drug_deal_no_weed")
		return
	
	
	pl.remove_story_item(StoryItem.ID.CANNABIS_SATIVA)
	Player.money += WEED_PRICE
	deals_done += 1
	current_deal = null
	DialogueManager._start_dialogue("drug_deal_done")
	GameData.save_game()










func save() -> Dictionary:
	var data = .save()
	data["know_deals"] = know_deals
	data["current_deal"] = current_deal
	data["deals_done"] = deals_done
	data["side_hustle_seen"] = side_hustle_seen
	data["side_hustle_day"] = side_hustle_day
	
	return data


func load(data: Dictionary):
	.load(data)
	know_deals = GameData.read_dict(data, "know_deals", false)
	current_deal = GameData.read_dict(data, "current_deal", null)
	deals_done = GameData.read_dict(data, "deals_done", 0)
	side_hustle_seen = GameData.read_dict(data, "side_hustle_seen", 0)
	side_hustle_day = GameData.read_dict(data, "side_hustle_day", - 1)
