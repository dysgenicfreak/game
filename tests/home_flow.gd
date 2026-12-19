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
	var manager = current_scene.get_node("Areas/HomeAreaManager")
	manager.enter_area("HomeEntrance")
	yield(create_timer(0.2), "timeout")
	var room = manager.find_node("HomeEntranceScene", true, false)
	var player = root.get_node("Player")
	var yn = root.get_node("YNDialgoue")
	var ok = root.get_node("OkayDialgue")
	var started = player.time
	var happiness = player.happiness
	room.find_node("TvButton").emit_signal("pressed")
	yn.find_node("NoButton").emit_signal("pressed")
	assert(player.time == started and player.happiness == happiness)
	room.find_node("TvButton").emit_signal("pressed")
	yn.find_node("OkayButton").emit_signal("pressed")
	assert(player.time == started + 1 and player.happiness == min(100,happiness+5))
	print("TV confirm and cancel passed")
	room.find_node("TableButton").emit_signal("pressed")
	assert(ok.get_child(0).visible and str(player.money) in ok.find_node("outcome").text)
	print("BUDGET ", ok.find_node("outcome").text)
	ok.find_node("OkayButton").emit_signal("pressed")
	var chicken = root.get_node("GameData").SHOP_CODES.FOOD_CHICKEN
	var initial_units = chicken_count(player, chicken)
	assert(initial_units > 0)
	room.find_node("KitchenButton").emit_signal("pressed")
	yn.find_node("NoButton").emit_signal("pressed")
	assert(chicken_count(player, chicken) == initial_units and player.time == started + 1)
	var before_food = player.hunger
	room.find_node("KitchenButton").emit_signal("pressed")
	yn.find_node("OkayButton").emit_signal("pressed")
	assert(chicken_count(player, chicken) == initial_units - 1 and player.time == started + 1.5)
	assert(player.hunger == min(100, before_food + 30))
	var saved = root.get_node("GameData").load_game(0)
	assert(saved["player"]["time"] == player.time)
	while room.has_chicken():
		player.use_item(chicken)
	room.find_node("KitchenButton").emit_signal("pressed")
	assert(ok.get_child(0).visible and "chicken" in ok.find_node("outcome").text)
	print("KITCHEN cancel, cook, saved time and no ingredients passed")
	print("SMOKE PASS")
	quit()

func chicken_count(player, chicken):
	for item in player.inventory:
		if item["id"] == chicken:
			return item["count"]
	return 0
