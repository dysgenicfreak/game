extends Button



func _on_WatchTVButton_pressed() -> void :
	var energy_cost = 5
	




	
	if Player.energy < energy_cost:
		OkayDialgue.render("Message", "You do not have enough energy")
		yield(OkayDialgue, "result_done")
		return
		
	
	YNDialgoue.render("Confirm", "Are you sure you want to\nWatch TV for 90 minutes?\nThis will consume 5 Energy")
	
	yield(YNDialgoue, "result_done")
	if YNDialgoue.confirmed:
		var init_data = Player.capture_initial_vfx_data()
		ActionTimer.start("Watching TV", 1.5)
		yield(ActionTimer, "result_done")
		Player.happiness += 4
		Player.energy -= energy_cost
		Player.increace_time(1.5)
		Player.show_result_vfx(init_data, true, "Rewards")
		
		find_parent("Interface")._on_time_update()
		Player.update_perks()
		GameData.save_game()

