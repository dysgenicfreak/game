extends Node2D


func _ready() -> void :
	
	if int(Dialogic.get_variable("IntroPlayed")) != 1:
		DialogueManager._start_dialogue("intro_timeline")
	
	

	find_node("DayAnnouncer").visible = false
	
	GameData.set_game_state(GameData.GAME_STATES.PLAYING)
	
	
	yield(get_tree(), "idle_frame")
	GameData.load_game()
	GameData.save_game()

	
	Player.add_basic_outfits()

	Player.fetch_messages()
	Player.update_perks()
	
	GameData.emit_signal("update_messages")
	
	GameData.connect("announce_day", self, "_on_announce_day")
	GameData.emit_signal("update_counters")
	GameData.emit_signal("update_time")
	
	
	
	Player.move_to_current_area()
		
	yield(get_tree().create_timer(1), "timeout")
	set_process(true)


func _process(delta: float) -> void :


	




	
	





	

	
	var game_running = (GameData.game_state == GameData.GAME_STATES.PLAYING)
	
	
	var pass_con = game_running and GameData.player_moving
	
	
	if pass_con == true:
		var time_increase_ammount = delta / 8
		pass_time(time_increase_ammount)
	
	
	
	if Player.time >= 24:
		GameData.set_game_state(GameData.GAME_STATES.PAUSED)
		Player.next_day()
		


func pass_time(ammount: float):
	Player.increace_time(ammount)


func _on_Interface_render_character() -> void :
	find_node("Character").render_character(Player.character)


func _on_Interface_map_changed() -> void :



	pass


func _on_announce_day() -> void :
	get_tree().paused = true
	var announcer: = find_node("DayAnnouncer")
	announcer.announce(Player.days + 1)

	
