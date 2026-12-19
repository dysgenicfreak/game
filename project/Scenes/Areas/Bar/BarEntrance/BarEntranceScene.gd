extends "res://Scripts/Classes/LocationManager.gd"

func _ready() -> void :
	button_nodes = {
		"lilly": "Illuminator/LillyButton/"
	}
	show_entities()
	
	
	
	var manager = get_manager()
	if manager == null:
		return
	if not manager.is_open():
		DialogueManager._start_dialogue("bar_closed")
	
	
func _on_ExitButton_pressed() -> void :
	
	request_scene_change("BarOutside")


func _on_LillyButton_pressed() -> void :
	
	var char_node = get_node(GameData.ENTITIES_PATHS["lilly"])
	if char_node != null:
		
		if char_node.has_method("interaction"):
			char_node.interaction()
		else:
			printerr("Could not find the method interact on lilly")



func _on_TvButton_pressed() -> void :
	var manager = get_manager()
	if manager == null:
		return
	if not manager.is_open():
		OkayDialgue.render("TV", "The TV is off. The bar is closed.")
		return
	var lilly = GameData.get_entity("lilly")
	if lilly == null:
		return
	if lilly.tv_fixed:
		OkayDialgue.render("TV", "You watch the broadcast for a while.")
	elif lilly.first_meeting:
		OkayDialgue.render("TV", "The TV is broken. Talk to Lilly first.")
	else:
		lilly.tv_quest()


func _on_StaffDoorButton_pressed() -> void :
	var manager = get_manager()
	if manager == null:
		return
	var lilly = GameData.get_entity("lilly")
	var board = "Open daily from %d:00 to %d:00" % [int(manager.open_time), int(manager.close_time)]
	if lilly == null or not lilly.need_help:
		board += "\nLilly has not offered you the job yet. Talk to her first."
	elif not manager.is_open():
		board += "\nThe bar is closed right now."
	elif manager.worked_today:
		board += "\nYou have already worked today."
	elif Player.energy < 6:
		board += "\nYou need 6 energy to work (you have %d)." % int(Player.energy)
	else:
		board += "\nYou can work now! Use the Work button to start your shift."
	OkayDialgue.render("Shift board", board)


func _on_TableButton_pressed() -> void :
	var manager = get_manager()
	if manager == null:
		return
	if not manager.is_open():
		OkayDialgue.render("Take a break", "The bar is closed. You cannot take a break right now.")
		return
	if Player.energy >= Player.MAX_ENERGY:
		OkayDialgue.render("Take a break", "Your energy is already full.")
		return
	if YNDialgoue.get_child(0).visible:
		return
	YNDialgoue.render("Take a break", "Rest for 30 minutes to restore up to 2 energy?")
	yield(YNDialgoue, "result_done")
	if YNDialgoue.confirmed:
		Player.energy = min(Player.energy + 2, Player.MAX_ENERGY)
		Player.increace_time(0.5)
		GameData.emit_signal("update_counters")
		GameData.save_game()


func _on_WorkButton_pressed():
	
	if get_manager() == null:
		return
	if get_manager().is_open():
		if get_manager().worked_today:
			DialogueManager._start_dialogue("bar_already_worked")
			return
		if Player.energy >= 6:
			Player.energy -= 6
			
			var pl = GameData.get_entity("player")
			if pl != null:
				if pl.has_effect(Effects.ID.TIRED):
					pl.inc_happiness( - 10)
			request_scene_change("BarMiniGame")
		else:
			DialogueManager._start_dialogue("bar_no_energy")
			pass
	else:
		DialogueManager._start_dialogue("bar_closed")
		pass
