extends SceneTree

func _init():
	var sandbox_dir = OS.get_environment("XDG_DATA_HOME")
	if sandbox_dir.empty() or OS.get_user_data_dir() != sandbox_dir.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox_dir.plus_file(".disposable-test")):
		printerr("Use a disposable XDG_DATA_HOME as documented in MISTRAL_HANDOVER.md.")
		quit(2)
		return
	call_deferred("exercise")

func drive_dialogue(dm, max_steps = 600):
	var guard = 0
	while dm.get_child_count() > 0 and guard < max_steps:
		guard += 1
		var canvas = dm.get_child(dm.get_child_count() - 1)
		if not canvas is CanvasLayer:
			yield(create_timer(0.05), "timeout")
			continue
		var dlg = canvas.get("dialog_node")
		if dlg == null:
			yield(create_timer(0.05), "timeout")
			continue
		if dlg.get("waiting"):
			yield(create_timer(0.1), "timeout")
			continue
		var options_node = dlg.get_node_or_null("Options")
		if options_node != null and options_node.get_child_count() > 0 and dlg.get("waiting_for_answer"):
			var btn = options_node.get_child(0)
			if btn.has_meta("event_idx") and btn.has_meta("question_idx"):
				dlg.answer_question(0, btn.get_meta("event_idx"), btn.get_meta("question_idx"))
			else:
				btn.emit_signal("pressed")
		else:
			var tb = dlg.get_node_or_null("TextBubble")
			if tb != null and not tb.is_finished():
				tb.skip()
			dlg._load_next_event()
		yield(create_timer(0.05), "timeout")

func has_task(pl, task_id):
	for t in pl.tasks:
		if t["id"] == task_id:
			return t
	return null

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
	var dm = root.get_node("DialogueManager")
	var lilly = gd.get_entity("lilly")
	var pl_entity = gd.get_entity("player")

	# --- Setup: first_meeting=true, antenna already in inventory ---
	lilly.first_meeting = true
	lilly.tv_fixed = false
	lilly.need_help = false
	lilly.known_tasks = []
	lilly.update_tasks()
	if not pl_entity.has_story_item(StoryItem.ID.BAR_TV_ANTENNA):
		pl_entity.add_story_item(StoryItem.ID.BAR_TV_ANTENNA)

	# Set time to an open hour before entering the bar
	player.time = 12.0

	var bar_manager = current_scene.get_node("Areas/BarAreaManagerr")
	bar_manager.enter_area("BarEntrance")
	yield(create_timer(0.3), "timeout")
	var room = bar_manager.get_child(0)
	assert(room != null)

	# --- Overnight opening hours ---
	player.time = 1.0
	assert(bar_manager.is_open(), "Bar should be open at 1 AM (before close_time 2 AM)")
	player.time = 5.0
	assert(not bar_manager.is_open(), "Bar should be closed at 5 AM")
	player.time = 12.0
	assert(bar_manager.is_open(), "Bar should be open at noon")
	print("OVERNIGHT HOURS PASS")

	# --- Sequence break: first_meeting=true + antenna, TV clicks are harmless ---
	player.time = 12.0
	room.find_node("TvButton").emit_signal("pressed")
	assert(ok.get_child(0).visible, "TV should show hint when first_meeting")
	assert("lilly" in ok.find_node("outcome").text.to_lower(), "Hint should mention Lilly")
	ok.find_node("OkayButton").emit_signal("pressed")

	room.find_node("TvButton").emit_signal("pressed")
	ok.find_node("OkayButton").emit_signal("pressed")

	assert(pl_entity.has_story_item(StoryItem.ID.BAR_TV_ANTENNA), "Antenna must remain before introduction")
	assert(not lilly.need_help, "Job must stay locked before introduction")
	assert(lilly.first_meeting, "Introduction must still be pending")
	assert(not ("task1" in lilly.known_tasks), "Repair quest must not start before introduction")
	assert(not lilly.tv_fixed, "TV must not be fixed before introduction")
	print("SEQUENCE BREAK PASS")

	# --- Introduction is still reachable: click Lilly starts the intro dialogue ---
	room.get_node("Illuminator/LillyButton/idle").emit_signal("pressed")
	yield(create_timer(0.2), "timeout")
	assert(dm.get_child_count() > 0, "Introduction dialogue should start when clicking Lilly")
	print("INTRO REACHABLE PASS")

	# --- Drive the introduction Dialogic timeline to completion ---
	yield(drive_dialogue(dm), "completed")
	yield(create_timer(0.2), "timeout")

	assert(not lilly.first_meeting, "Introduction should set first_meeting=false")
	assert(gd.AREA_CODES.GNH_HOTEL in pl_entity.discovered_areas, "Hotel should be unlocked")
	var gnh_task = has_task(pl_entity, 1)
	assert(gnh_task != null, "Checking GNH task should be added")
	print("INTRO DIALOGIC PASS")

	# --- end_first_meeting moved the player; re-enter the bar ---
	player.time = 12.0
	bar_manager.enter_area("BarEntrance")
	yield(create_timer(0.3), "timeout")
	room = bar_manager.get_child(0)
	assert(room != null)

	# --- Repair path step 1: click TV with broken set -> not_fixed dialogue, task known ---
	var pl_check = gd.get_entity("player")
	assert(pl_check.has_story_item(StoryItem.ID.BAR_TV_ANTENNA), "Antenna should still be present")
	room.find_node("TvButton").emit_signal("pressed")
	yield(create_timer(0.2), "timeout")
	assert(dm.get_child_count() > 0, "TV quest dialogue should start")
	yield(drive_dialogue(dm), "completed")
	yield(create_timer(0.2), "timeout")
	assert("task1" in lilly.known_tasks, "task1 should be known after first TV click")
	assert(pl_entity.has_story_item(StoryItem.ID.BAR_TV_ANTENNA), "Antenna should remain after not_fixed dialogue")
	assert(not lilly.tv_fixed, "TV should still be broken")
	print("TV QUEST START PASS")

	# --- Repair path step 2: click TV again -> fixed dialogue -> fix_tv() ---
	room.find_node("TvButton").emit_signal("pressed")
	yield(create_timer(0.2), "timeout")
	assert(dm.get_child_count() > 0, "TV fixed dialogue should start")
	yield(drive_dialogue(dm), "completed")
	yield(create_timer(0.2), "timeout")

	assert(lilly.tv_fixed, "TV should be fixed after repair dialogue")
	assert(lilly.need_help, "Job should be unlocked after repair")
	assert(not pl_entity.has_story_item(StoryItem.ID.BAR_TV_ANTENNA), "Antenna should be consumed by repair")
	assert(lilly.current_story_index == 1, "Story index should advance to 1")
	var task1 = null
	for t in lilly.completed_tasks:
		if t == "task1":
			task1 = t
	assert(task1 != null, "task1 should be completed")
	print("TV REPAIR DIALOGIC PASS")

	# --- Save/reload: correct state survives ---
	var saved = gd.load_game(0)
	var saved_lilly = saved["entities"]["lilly"] if saved.has("entities") and saved["entities"].has("lilly") else null
	# Reload from save and verify through the live entities
	gd.load_game(0)
	yield(create_timer(0.3), "timeout")
	var lilly2 = gd.get_entity("lilly")
	var pl2 = gd.get_entity("player")
	assert(lilly2.tv_fixed, "tv_fixed should survive save/reload")
	assert(lilly2.need_help, "need_help should survive save/reload")
	assert(not pl2.has_story_item(StoryItem.ID.BAR_TV_ANTENNA), "Antenna should stay consumed after reload")
	assert(gd.AREA_CODES.GNH_HOTEL in pl2.discovered_areas, "Hotel unlock should survive reload")
	print("SAVE/RELOAD PASS")

	# --- Shift board: answers 'Can I work now?' ---
	# Re-enter bar fresh
	bar_manager.enter_area("BarEntrance")
	yield(create_timer(0.3), "timeout")
	room = bar_manager.get_child(0)
	player.time = 12.0
	bar_manager.worked_today = false
	player.energy = 10

	# Job unlocked, bar open, not worked, enough energy -> can work
	room.find_node("StaffDoorButton").emit_signal("pressed")
	assert(ok.get_child(0).visible, "Shift board should be visible")
	var board = ok.find_node("outcome").text
	assert("can work now" in board.to_lower(), "Board should say player can work")
	ok.find_node("OkayButton").emit_signal("pressed")
	print("SHIFT BOARD CAN WORK PASS")

	# Job locked -> reason shown
	lilly.need_help = false
	room.find_node("StaffDoorButton").emit_signal("pressed")
	board = ok.find_node("outcome").text
	assert("lilly" in board.to_lower() and "job" in board.to_lower(), "Board should say talk to Lilly")
	ok.find_node("OkayButton").emit_signal("pressed")
	lilly.need_help = true
	print("SHIFT BOARD JOB LOCKED PASS")

	# Bar closed -> reason shown
	player.time = 5.0
	room.find_node("StaffDoorButton").emit_signal("pressed")
	board = ok.find_node("outcome").text
	assert("closed" in board.to_lower(), "Board should say bar is closed")
	ok.find_node("OkayButton").emit_signal("pressed")
	player.time = 12.0
	print("SHIFT BOARD CLOSED PASS")

	# Already worked -> reason shown
	bar_manager.worked_today = true
	room.find_node("StaffDoorButton").emit_signal("pressed")
	board = ok.find_node("outcome").text
	assert("already worked" in board.to_lower(), "Board should say already worked")
	ok.find_node("OkayButton").emit_signal("pressed")
	bar_manager.worked_today = false
	print("SHIFT BOARD WORKED PASS")

	# Low energy -> reason shown
	player.energy = 3
	room.find_node("StaffDoorButton").emit_signal("pressed")
	board = ok.find_node("outcome").text
	assert("6 energy" in board.to_lower() or "energy" in board.to_lower(), "Board should mention energy requirement")
	ok.find_node("OkayButton").emit_signal("pressed")
	player.energy = 10
	print("SHIFT BOARD LOW ENERGY PASS")

	# --- Table: closed bar explains unavailability ---
	player.time = 5.0
	player.energy = 10
	var time_before = player.time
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
	var energy_before = player.energy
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
	var saved2 = gd.load_game(0)
	assert(saved2["player"]["time"] == player.time, "Saved time should match player time")
	print("TABLE CONFIRM + SAVE PASS")

	# --- Table: energy cap at MAX_ENERGY ---
	player.energy = player.MAX_ENERGY - 1
	player.time = 12.0
	room.find_node("TableButton").emit_signal("pressed")
	yn.find_node("OkayButton").emit_signal("pressed")
	yield(create_timer(0.1), "timeout")
	assert(player.energy == player.MAX_ENERGY, "Energy should be capped at max")
	print("TABLE ENERGY CAP PASS")

	# --- Table: duplicate-click guard — click twice, then CONFIRM ---
	# If the guard works, only one handler is pending. Confirming should
	# advance exactly 0.5h and restore exactly 2 energy (subject to cap).
	# If the guard fails, two handlers would both confirm: +1.0h and +4 energy.
	player.energy = 10
	player.time = 12.0
	time_before = player.time
	energy_before = player.energy
	room.find_node("TableButton").emit_signal("pressed")
	assert(yn.get_child(0).visible, "YN dialog should be visible (first click)")
	room.find_node("TableButton").emit_signal("pressed")
	# Second click must be ignored while prompt is open
	yn.find_node("OkayButton").emit_signal("pressed")
	yield(create_timer(0.2), "timeout")
	assert(player.time == time_before + 0.5, "Duplicate-click: exactly 0.5h should elapse, got %s" % str(player.time - time_before))
	assert(player.energy == energy_before + 2, "Duplicate-click: exactly 2 energy should be restored, got %s" % str(player.energy - energy_before))
	print("TABLE DUPLICATE-CLICK CONFIRM PASS")

	print("SMOKE PASS")
	quit()
