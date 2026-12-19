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
	var manager = gd.get_area_manager("gnh")
	manager.clients = []
	player.sandbox_mode = false
	seed(12345)
	for i in range(100):
		gd.emit_signal("update_time")
	assert(manager.clients.size() > 0)
	manager.clients = []
	player.sandbox_mode = true
	gd.emit_signal("update_time")
	assert(manager.clients.size() == manager.rooms[0].size())
	for room in manager.rooms[0]:
		assert(not manager.room_is_empty(room))
	var area_manager = current_scene.get_node("Areas/GNHAreaManager")
	assert(area_manager.locations.has("GNHFloor2"))
	assert(manager.rooms[1].size() == 5)
	for room in [201, 202, 203, 204, 205]:
		assert(room in manager.rooms[1])
	var floor_scene = load(area_manager.locations["GNHFloor2"])
	var floor_node = floor_scene.instance()
	assert(floor_node.get_node("Background/DoorsContainer/Door201") != null)
	floor_node.free()
	var selector = load("res://Scenes/Areas/GNH/GNHTimelineMaker/Selector.gd").new()
	for position_id in range(5):
		assert(selector.playable_hotel_scene(position_id))
	assert(not selector.playable_hotel_scene(99))
	selector.free()
	var elevator = load("res://Scenes/Areas/GNH/GNHElevator/GNHElevatoScene.tscn").instance()
	player.sandbox_mode = false
	manager.player_ranking = 0
	elevator._update_floor2_button()
	assert(elevator.get_node("CenterContainer/VBoxContainer/Floor 2A").disabled)
	player.sandbox_mode = true
	elevator._update_floor2_button()
	assert(not elevator.get_node("CenterContainer/VBoxContainer/Floor 2A").disabled)
	elevator.free()
	var lana = gd.get_entity("lana")
	lana.accepted_at_gnh = true
	var client = load("res://Scripts/Customer.gd").new()
	client.generate(2)
	manager.clients.append({"client_data": client.export_data(), "room": 201})
	player.energy = player.MAX_ENERGY
	manager.player_ranking = 0
	manager.serve_client_at(201)
	assert(manager.current_room == 201)
	assert(player.sex_partner != null)
	manager.remove_client_at_room(201)
	assert(manager.room_is_empty(201))
	print("SMOKE PASS")
	quit()
