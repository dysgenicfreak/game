extends SceneTree

func _init():
	var sandbox_dir = OS.get_environment("XDG_DATA_HOME")
	if sandbox_dir.empty() or OS.get_user_data_dir() != sandbox_dir.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox_dir.plus_file(".disposable-test")):
		printerr("Use a disposable XDG_DATA_HOME as documented in MISTRAL_HANDOVER.md.")
		quit(2)
		return
	call_deferred("exercise")

func exercise():
	var first = ProjectSettings.get_setting("application/run/main_scene")
	print("BOOT ", change_scene(first))
	yield(create_timer(0.25), "timeout")
	print("ENTRY ", current_scene.filename)
	current_scene.find_node("AcceptButton").emit_signal("pressed")
	print("BEFORE_PLAY ", current_scene.get_node("BeforePlay").visible)
	current_scene.find_node("OkayButton").emit_signal("pressed")
	yield(create_timer(0.4), "timeout")
	print("MENU ", current_scene.filename)
	current_scene.find_node("NewGameButton").emit_signal("pressed")
	var slots = current_scene.get_node("CampaignScreen")
	print("SLOTS ", slots.is_visible_in_tree(), " count ", slots.campaigns.size())
	slots.campaigns[0].emit_signal("slot_button_pressed", 0)
	yield(create_timer(3.0), "timeout")
	print("NEXT ", current_scene.filename)
	current_scene.find_node("NextButton").emit_signal("pressed")
	yield(create_timer(2.0), "timeout")
	print("NAME ", current_scene.filename)
	current_scene.find_node("NameInput").text = "Tester"
	current_scene.find_node("Button").emit_signal("pressed")
	yield(create_timer(3.0), "timeout")
	print("GAME ", current_scene.filename)

	var gd = root.get_node("GameData")
	var player = root.get_node("Player")
	var yn = root.get_node("YNDialgoue")
	var ok = root.get_node("OkayDialgue")
	var lilly = gd.get_entity("lilly")
	var pl_entity = gd.get_entity("player")

	# Set time to an open hour before entering the bar to avoid the auto bar_closed dialogue
	player.time = 12.0

	var bar_manager = current_scene.get_node("Areas/BarAreaManagerr")
	bar_manager.enter_area("BarEntrance")
	yield(create_timer(0.3), "timeout")
	var room = bar_manager.find_node("BarEntranceScene", true, false)
	assert(room != null)

	# --- Overnight opening hours ---
	player.time = 1.0
	assert(bar_manager.is_open(), "Bar should be open at 1 AM (before close_time 2 AM)")
	player.time = 5.0
	assert(not bar_manager.is_open(), "Bar should be closed at 5 AM")
	player.time = 12.0
	assert(bar_manager.is_open(), "Bar should be open at noon")
	print("OVERNIGHT HOURS PASS")

	# --- TV: closed bar shows off message ---
	player.time = 5.0
	lilly.tv_fixed = false
	room.find_node("TvButton").emit_signal("pressed")
	assert(ok.get_child(0).visible, "OK dialog should be visible for closed-bar TV")
	assert("off" in ok.find_node("outcome").text.to_lower(), "TV off message expected")
	ok.find_node("OkayButton").emit_signal("pressed")
	print("TV CLOSED PASS")

	# --- TV: open bar + broken TV routes through Lilly's tv_quest ---
	player.time = 12.0
	lilly.tv_fixed = false
	lilly.known_tasks = []
	lilly.update_tasks()
	room.find_node("TvButton").emit_signal("pressed")
	assert("task1" in lilly.known_tasks, "tv_quest should mark task1 as known")
	print("TV BROKEN ROUTE PASS")

	# --- TV: repaired TV shows broadcast message, no quest re-trigger ---
	lilly.tv_fixed = true
	lilly.known_tasks = ["task1"]
	lilly.update_tasks()
	pl_entity.add_story_item(StoryItem.ID.BAR_TV_ANTENNA)
	room.find_node("TvButton").emit_signal("pressed")
	assert(ok.get_child(0).visible, "OK dialog should be visible for repaired TV")
	assert(pl_entity.has_story_item(StoryItem.ID.BAR_TV_ANTENNA), "Antenna must not be consumed on repeat interaction")
	assert(lilly.tv_fixed, "tv_fixed must remain true")
	ok.find_node("OkayButton").emit_signal("pressed")

	# Repeat click after repair: still no consumption, still no quest progress
	room.find_node("TvButton").emit_signal("pressed")
	assert(pl_entity.has_story_item(StoryItem.ID.BAR_TV_ANTENNA), "Antenna must not be consumed on repeat click")
	ok.find_node("OkayButton").emit_signal("pressed")
	print("TV REPAIRED + REPEAT PASS")

	# --- Staff door: shift board shows info without changing state ---
	player.time = 12.0
	bar_manager.worked_today = false
	player.energy = 10
	var time_before = player.time
	var energy_before = player.energy
	room.find_node("StaffDoorButton").emit_signal("pressed")
	assert(ok.get_child(0).visible, "OK dialog should be visible for shift board")
	var board_text = ok.find_node("outcome").text
	assert("10:00" in board_text and "2:00" in board_text, "Opening hours should be shown")
	assert("not worked" in board_text.to_lower(), "Worked status should be shown")
	assert("10" in board_text and "6" in board_text, "Energy status should be shown")
	ok.find_node("OkayButton").emit_signal("pressed")
	assert(player.time == time_before and player.energy == energy_before, "Shift board must not change time or energy")
	print("STAFF DOOR PASS")

	# --- Staff door: already worked status ---
	bar_manager.worked_today = true
	room.find_node("StaffDoorButton").emit_signal("pressed")
	assert("already worked" in ok.find_node("outcome").text.to_lower(), "Already-worked status expected")
	ok.find_node("OkayButton").emit_signal("pressed")
	bar_manager.worked_today = false
	print("STAFF DOOR WORKED STATUS PASS")

	# --- Table: closed bar explains unavailability, no time charged ---
	player.time = 5.0
	player.energy = 10
	time_before = player.time
	room.find_node("TableButton").emit_signal("pressed")
	assert(ok.get_child(0).visible, "OK dialog should explain closed bar")
	assert("closed" in ok.find_node("outcome").text.to_lower(), "Closed-bar explanation expected")
	ok.find_node("OkayButton").emit_signal("pressed")
	assert(player.time == time_before, "No time should be charged when bar is closed")
	print("TABLE CLOSED PASS")

	# --- Table: full energy explains unavailability ---
	player.time = 12.0
	player.energy = player.MAX_ENERGY
	room.find_node("TableButton").emit_signal("pressed")
	assert(ok.get_child(0).visible, "OK dialog should explain full energy")
	assert("full" in ok.find_node("outcome").text.to_lower(), "Full-energy explanation expected")
	ok.find_node("OkayButton").emit_signal("pressed")
	print("TABLE FULL ENERGY PASS")

	# --- Table: cancel changes nothing ---
	player.energy = 10
	player.time = 12.0
	time_before = player.time
	energy_before = player.energy
	room.find_node("TableButton").emit_signal("pressed")
	assert(yn.get_child(0).visible, "YN dialog should be visible for break prompt")
	yn.find_node("NoButton").emit_signal("pressed")
	yield(create_timer(0.1), "timeout")
	assert(player.time == time_before and player.energy == energy_before, "Cancel must change nothing")
	print("TABLE CANCEL PASS")

	# --- Table: confirm advances time, restores energy, saves ---
	room.find_node("TableButton").emit_signal("pressed")
	assert(yn.get_child(0).visible, "YN dialog should be visible for break prompt")
	yn.find_node("OkayButton").emit_signal("pressed")
	yield(create_timer(0.1), "timeout")
	assert(player.time == time_before + 0.5, "Confirm should advance time by 0.5h")
	assert(player.energy == energy_before + 2, "Confirm should restore 2 energy")
	var saved = gd.load_game(0)
	assert(saved["player"]["time"] == player.time, "Saved time should match player time")
	print("TABLE CONFIRM + SAVE PASS")

	# --- Table: energy cap at MAX_ENERGY ---
	player.energy = player.MAX_ENERGY - 1
	player.time = 12.0
	room.find_node("TableButton").emit_signal("pressed")
	yn.find_node("OkayButton").emit_signal("pressed")
	yield(create_timer(0.1), "timeout")
	assert(player.energy == player.MAX_ENERGY, "Energy should be capped at max")
	print("TABLE ENERGY CAP PASS")

	# --- Table: guard against repeated clicks while prompt is open ---
	player.energy = 10
	player.time = 12.0
	room.find_node("TableButton").emit_signal("pressed")
	assert(yn.get_child(0).visible, "YN dialog should be visible")
	# Click TableButton again while prompt is open - should be ignored
	room.find_node("TableButton").emit_signal("pressed")
	yn.find_node("NoButton").emit_signal("pressed")
	yield(create_timer(0.1), "timeout")
	assert(player.time == 12.0 and player.energy == 10, "Repeated click guard failed")
	print("TABLE REPEAT GUARD PASS")

	print("SMOKE PASS")
	quit()
