extends Button



func _on_HomeWorkoutButton_pressed() -> void :
	var energy_cost = 5




	
	
	if Player.energy < energy_cost:
		OkayDialgue.render("Message", "You do not have enough energy to workout")
		yield(OkayDialgue, "result_done")
		return
	
	YNDialgoue.render("Confirm", "Are you sure you want to\nworkout at home for 2 hours?\nThis will consume 5 Energy")
	
	yield(YNDialgoue, "result_done")
	if YNDialgoue.confirmed:
		var init_data = Player.capture_initial_vfx_data()
		ActionTimer.start("Home workout", 2)
		yield(ActionTimer, "result_done")
		Player.energy -= energy_cost
		Player.fitness += 5
		Player.no_workout_days = 0
		Player.increace_time(2)
		Player.show_result_vfx(init_data, true, "Rewards")
		
		find_parent("Interface")._on_time_update()
		Player.update_perks()
		GameData.save_game()
