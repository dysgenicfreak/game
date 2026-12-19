extends Button



func _on_RestButton_pressed() -> void :
	




	
	




		
	
	YNDialgoue.render("Confirm", "Are you sure you want to sleep?")
	
	
	
	
	yield(YNDialgoue, "result_done")
	if YNDialgoue.confirmed:
		var init_data = Player.capture_initial_vfx_data()
		ActionTimer.start("Sleeping", 2)
		yield(ActionTimer, "result_done")
		Player.sleep(false)
		
		for part in get_tree().get_nodes_in_group("game_controller"):
			part.emit_signal("update_time")
		
		Player.show_result_vfx(init_data, true, "Rewards")
		
	
	pass
