extends SceneTree


func _init():
	var sandbox_dir = OS.get_environment("XDG_DATA_HOME")
	if sandbox_dir.empty() or OS.get_user_data_dir() != sandbox_dir.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox_dir.plus_file(".disposable-test")):
		printerr("Use a disposable XDG_DATA_HOME as documented in MISTRAL_HANDOVER.md.")
		quit(2)
		return
	call_deferred("exercise")


func drive_dialogue(dm, pick_index, max_steps = 600):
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
			var tb = dlg.get_node_or_null("TextBubble")
			if tb != null and not tb.is_finished():
				tb.skip()
			else:
				var buttons = options_node.get_children()
				var index = clamp(pick_index, 0, buttons.size() - 1)
				var btn = buttons[index]
				dlg.answer_question(index, btn.get_meta("event_idx"), btn.get_meta("question_idx"))
		else:
			var tb2 = dlg.get_node_or_null("TextBubble")
			if tb2 != null and not tb2.is_finished():
				tb2.skip()
			dlg._load_next_event()
		yield(create_timer(0.05), "timeout")


func exercise():
	var first = ProjectSettings.get_setting("application/run/main_scene")
	change_scene(first)
	yield(create_timer(0.25), "timeout")
	current_scene.find_node("AcceptButton").emit_signal("pressed")
	current_scene.find_node("OkayButton").emit_signal("pressed")
	yield(create_timer(0.4), "timeout")
	current_scene.find_node("NewGameButton").emit_signal("pressed")
	var slots = current_scene.get_node("CampaignScreen")
	slots.campaigns[0].emit_signal("slot_button_pressed", 0)
	yield(create_timer(3.0), "timeout")
	current_scene.find_node("NextButton").emit_signal("pressed")
	yield(create_timer(2.0), "timeout")
	current_scene.find_node("NameInput").text = "Tester"
	current_scene.find_node("Button").emit_signal("pressed")
	yield(create_timer(3.0), "timeout")

	var gd = root.get_node("GameData")
	var player = root.get_node("Player")
	var dm = root.get_node("DialogueManager")
	var pl = gd.get_entity("player")
	var chr = gd.get_entity("christy")
	var bar_manager = current_scene.get_node("Areas/BarAreaManagerr")
	var gnh_manager = gd.get_area_manager("gnh")
	var street_work = load("res://Scenes/Areas/Bar/BarOutside/StreetWork.gd").new()
	root.add_child(street_work)
	seed(12345)

	# --- New timelines exist with the expected names ---
	for pair in [["timeline-1700000001.json", "street_approach"], ["timeline-1700000002.json", "street_decline"], ["timeline-1700000003.json", "christy_side_hustle_talk"]]:
		var timeline_file = File.new()
		var path = "res://dialogic/timelines/" + pair[0]
		assert(timeline_file.file_exists(path), pair[0] + " should exist")
		timeline_file.open(path, File.READ)
		var parsed = JSON.parse(timeline_file.get_as_text())
		timeline_file.close()
		assert(parsed.error == OK, pair[0] + " should be valid JSON")
		assert(parsed.result["metadata"]["name"] == pair[1], pair[0] + " should be named " + pair[1])
	print("TIMELINES PASS")

	# --- Availability hours ---
	player.sandbox_mode = false
	player.time = 22.0
	assert(street_work.is_available(), "Street work should be available at hour 22")
	player.time = 12.0
	assert(not street_work.is_available(), "Street work should not be available at hour 12")
	player.sandbox_mode = true
	assert(street_work.is_available(), "Sandbox mode should ignore the hour limit")
	player.sandbox_mode = false
	print("HOURS PASS")

	# --- Declining costs nothing ---
	player.time = 23.0
	player.energy = player.MAX_ENERGY
	var money_before = player.money
	var time_before = player.time
	var energy_before = player.energy
	street_work.start_flow()
	yield(create_timer(0.3), "timeout")
	assert(dm.get_child_count() > 0, "The street_approach dialogue should open")
	yield(drive_dialogue(dm, 1), "completed")
	yield(create_timer(0.2), "timeout")
	assert(dm.get_child_count() == 0, "The dialogue should be closed after declining")
	assert(player.money == money_before, "Declining must not change money")
	assert(player.time == time_before, "Declining must not advance time")
	assert(player.energy == energy_before, "Declining must not cost energy")
	print("DECLINE PASS")

	# --- Sandbox mode keeps the full hotel pay (hotel cut and fines bypassed) ---
	player.sandbox_mode = true
	pl.performance_multiplier = 1.0
	var client = load("res://Scripts/Customer.gd").new()
	client.generate(0)
	client.tier = 0
	client.max_poses = 2
	client.tip = false
	client.sick_chance = 0
	gnh_manager.current_sex_success_ratio = 1.0
	player.sex_partner = client
	player.money = 1000
	var hotel_start = player.money
	gnh_manager.reward_calcualtor()
	var hotel_pay = player.money - hotel_start
	player.money = 1000
	player.sex_partner = client
	gnh_manager.current_sex_success_ratio = 1.0
	street_work.client = client
	var street_start = player.money
	var result = gnh_manager.reward_calcualtor()
	street_work._on_service_finished(result[0], result[1], result[2], result[3])
	var street_pay = player.money - street_start
	assert(hotel_pay > 0, "Hotel pay should be positive")
	assert(abs(street_pay - hotel_pay) < 0.01, "Sandbox street pay should keep the full hotel pay")
	print("SANDBOX PAY PASS")

	# --- Normal mode keeps 0.7 of hotel pay (hotel cut applies) ---
	player.sandbox_mode = false
	player.money = 1000
	player.sex_partner = client
	gnh_manager.current_sex_success_ratio = 1.0
	street_work.client = client
	seed(4242)
	street_start = player.money
	result = gnh_manager.reward_calcualtor()
	street_work._on_service_finished(result[0], result[1], result[2], result[3])
	street_pay = player.money - street_start
	assert(abs(street_pay - 0.7 * hotel_pay) < 0.01, "Street pay should be 0.7 of hotel pay in normal mode")
	player.sandbox_mode = false
	print("PAY PASS")

	# --- Side-hustle roll with a forced random value ---
	player.time = 23.0
	chr.current_area = gd.AREA_CODES.BAR
	chr.current_scene = "BarOutside"
	player.move_to(gd.AREA_CODES.BAR, "BarOutside")
	yield(create_timer(0.3), "timeout")
	var scene = bar_manager.get_node("BarOutsideScene")
	scene.show_entities()
	var button = scene.get_node("BarOutsideBG/BG/ButtonsContainers/LookIntoAlleyButton")
	var christy_button = scene.get_node("BarOutsideBG/BG/ButtonsContainers/ChristyButton")
	assert(christy_button.visible, "Christy's hotspot should be visible at BarOutside after hours")
	chr.side_hustle_day = - 1
	button.visible = false
	scene._maybe_roll_side_hustle(0)
	assert(button.visible, "A forced successful roll should show the button")
	assert(chr.side_hustle_day == player.days, "A successful roll should mark the day")
	button.visible = false
	scene._maybe_roll_side_hustle(0)
	assert(not button.visible, "At most one success per day in normal mode")
	player.days += 1
	scene._maybe_roll_side_hustle(0)
	assert(button.visible, "A new day allows a new success")
	button.visible = false
	chr.side_hustle_day = - 1
	scene._maybe_roll_side_hustle(99)
	assert(not button.visible, "A forced failing roll should not show the button")
	player.sandbox_mode = true
	chr.side_hustle_day = player.days
	button.visible = false
	scene._maybe_roll_side_hustle(99)
	assert(button.visible, "Sandbox mode should succeed on every roll")
	button.visible = false
	scene._maybe_roll_side_hustle(99)
	assert(button.visible, "Sandbox mode should ignore the daily cap")
	player.sandbox_mode = false
	print("SIDE HUSTLE PASS")

	# --- Accept path: the CallNode reaches the scene's StreetWork and opens the picker ---
	player.time = 23.0
	player.energy = player.MAX_ENERGY
	var scene_street_work = scene.get_node("StreetWork")
	scene._on_AlleyButton_pressed()
	yield(create_timer(0.3), "timeout")
	assert(dm.get_child_count() > 0, "The street_approach dialogue should open from the Alley button")
	yield(drive_dialogue(dm, 0), "completed")
	yield(create_timer(0.2), "timeout")
	assert(scene_street_work.client != null, "Accepting should generate a street client")
	assert(player.sex_partner == scene_street_work.client, "Accepting should set the sex partner")
	assert(scene_street_work.picker != null, "Accepting should open the position picker")
	scene_street_work._free_picker()
	gd.emit_signal("show_ui", true)
	print("ACCEPT PASS")

	# --- Christy's new fields survive save and reload ---
	chr.side_hustle_seen = 5
	chr.side_hustle_day = 3
	var data = chr.save()
	chr.side_hustle_seen = 0
	chr.side_hustle_day = - 1
	chr.load(data)
	assert(chr.side_hustle_seen == 5, "side_hustle_seen should survive save and reload")
	assert(chr.side_hustle_day == 3, "side_hustle_day should survive save and reload")
	var old_data = chr.save()
	old_data.erase("side_hustle_seen")
	old_data.erase("side_hustle_day")
	chr.load(old_data)
	assert(chr.side_hustle_seen == 0, "Old saves should default side_hustle_seen to 0")
	assert(chr.side_hustle_day == - 1, "Old saves should default side_hustle_day to -1")
	print("CHRISTY SAVE PASS")

	print("SMOKE PASS")
	quit()
