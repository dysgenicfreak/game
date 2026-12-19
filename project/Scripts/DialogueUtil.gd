extends Node

"""
This script contains helper functions for te dialgue events
"""






func set_dialgue_definitions():
	
	Dialogic.set_variable("PlayerMoney", Player.money)
	Dialogic.set_variable("CHAR_PLAYER", Player.character.name)
	Dialogic.set_variable("CHAR_AMBER", Player.char_names["amber"]["name"])
	Dialogic.set_variable("CHAR_LILLY", Player.char_names["lilly"]["name"])
	Dialogic.set_variable("CHAR_LANA", Player.char_names["lana"]["name"])
	Dialogic.set_variable("CHAR_MATT", Player.char_names["matt"]["name"])
	Dialogic.set_variable("CHAR_CLARK", Player.char_names["clark"]["name"])
	Dialogic.set_variable("CHAR_MANDY", Player.char_names["mandy"]["name"])
	Dialogic.set_variable("CHAR_LANDLORD", Player.char_names["jim"]["name"])
	Dialogic.set_variable("CHAR_JUDITH", Player.char_names["judith"]["name"])
	Dialogic.set_variable("CHAR_CHRISTY", Player.char_names["christy"]["name"])
	pass







func change_music(array_vars):
	var music = array_vars[0]
	MusicManager.change_music(music)
	
func add_money(var_array):
	Player.money += int(var_array[0])
	GameData.emit_signal("update_counters")

func unlock_area(area):
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.discover_area(int(area[0]))
	pass

func add_item(var_array):
	var item_id = int(var_array[0])
	var count = int(var_array[1])
	
	
	Player.add_inventory_item(item_id, count)
	GameData.emit_signal("update_inventory")


func start_sex_scene(scene: Array):
	GameData.sex_scene_player().start_sex_scene(scene[0])





func prepare_landlord_sex_event():
	"""
	This is called in a dialogue before having sex with landlord to pay the rent
	"""
	var landlord = Customer.new()
	landlord.skin_index = 0
	landlord.customer_name = "Jim"
	landlord.rewarding = false
	landlord.end_events = 1
	Player.sex_partner = landlord


func change_entity_story_index(args):
	GameData.set_entity_story_index(args[0], int(args[1]))





func character_sleep():
	"""
	This is called when the player interacts with the bed and chooses to sleep
	"""
	var init_data = Player.capture_initial_vfx_data()


	Player.sleep(false)
	
	Player.show_result_vfx(init_data, true, "Rewards")
	GameData.emit_signal("update_time")
