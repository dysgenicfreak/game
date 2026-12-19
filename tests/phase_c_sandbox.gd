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
	var pl = gd.get_entity("player")
	var manager = gd.get_area_manager("gnh")
	var lana = gd.get_entity("lana")
	var street_work = load("res://Scenes/Areas/Bar/BarOutside/StreetWork.gd").new()
	root.add_child(street_work)

	# --- Hotel: sandbox bypasses the Lana acceptance, ranking tier and energy gates ---
	lana.accepted_at_gnh = false
	manager.player_ranking = 0
	player.energy = 0
	player.sandbox_mode = true
	var client = load("res://Scripts/Customer.gd").new()
	client.generate(2)
	manager.clients = [{"client_data": client.export_data(), "room": 201}]
	manager.serve_client_at(201)
	assert(manager.current_room == 201, "Sandbox should serve a tier-2 client with 0 energy and Lana not accepted")
	assert(player.energy == 0, "Serving in sandbox must not require energy")
	manager.remove_client_at_room(201)
	print("HOTEL GATES PASS")

	# --- Positions: sandbox lists every playable hotel position ---
	var selector = load("res://Scenes/Areas/GNH/GNHTimelineMaker/Selector.gd").new()
	selector.pos_selector = load("res://Interface/TimeLineMaker/PositionPicker.tscn")
	var expected_playable = 0
	for i in range(20):
		if selector.playable_hotel_scene(i):
			expected_playable += 1
	player.sandbox_mode = true
	root.add_child(selector)
	yield(create_timer(0.2), "timeout")
	var sandbox_count = selector.get_child_count()
	assert(sandbox_count == expected_playable, "Sandbox should list all playable hotel positions")
	player.sandbox_mode = false
	selector.populate()
	yield(create_timer(0.2), "timeout")
	var normal_count = selector.get_child_count()
	assert(normal_count == pl.sex_positions.size(), "Normal mode should list only unlocked positions")
	assert(sandbox_count >= normal_count)
	selector.queue_free()
	print("POSITION GATES PASS")

	# --- Timeline maker: sandbox allows the full position count ---
	var maker = load("res://Scenes/Areas/GNH/GNHTimelineMaker/GnhTimelineMaker.tscn").instance()
	root.add_child(maker)
	player.sex_partner = client
	var max_poses_const = load("res://Scripts/Customer.gd").get_script_constant_map()["MAXPOSES"]
	player.sandbox_mode = true
	maker.init(1)
	assert(maker.max_poses == max_poses_const, "Sandbox should allow MAXPOSES positions")
	player.sandbox_mode = false
	maker.init(1)
	assert(maker.max_poses == 1, "Normal mode should respect the requested position count")
	maker.queue_free()
	print("TIMELINE MAKER PASS")

	# --- Street work: hour gate ---
	player.time = 12.0
	player.sandbox_mode = false
	assert(not street_work.is_available(), "Street work should be blocked at noon in normal mode")
	player.sandbox_mode = true
	assert(street_work.is_available(), "Sandbox should ignore the street work hour limit")
	print("HOUR GATE PASS")

	# --- Street work: money is not deducted for a sandboxed action ---
	pl.performance_multiplier = 1.0
	player.sandbox_mode = true
	player.money = 1000
	street_work.client = client
	player.sex_partner = client
	street_work._on_service_finished(100, 20, 0, false)
	assert(player.money == 1000, "Sandbox street service must not deduct the hotel cut or fines")
	player.sandbox_mode = false
	player.money = 1000
	street_work.client = client
	player.sex_partner = client
	seed(4242)
	street_work._on_service_finished(100, 20, 0, false)
	assert(abs(player.money - 964.0) < 0.01, "Normal mode keeps the 0.7 street pay (120 hotel total minus 30% cut, no fine)")
	print("MONEY GATE PASS")

	# --- Street work: energy gate ---
	player.time = 23.0
	player.energy = 0
	player.sandbox_mode = false
	street_work.client = null
	street_work.start_flow()
	assert(street_work.client == null, "Normal mode with 0 energy should block street work")
	player.sandbox_mode = true
	street_work.start_flow()
	assert(street_work.client != null, "Sandbox with 0 energy should still start street work")
	street_work.client = null
	print("ENERGY GATE PASS")

	print("SMOKE PASS: phase-c-sandbox-gates")
	print("SMOKE PASS")
	quit()
