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
	var player_entity = gd.get_entity("player")
	player_entity.performance_multiplier = 1.0
	var street = load("res://Scenes/Areas/Bar/BarOutside/StreetWork.gd").new()
	root.add_child(street)
	player.sandbox_mode = false
	player.time = 22
	assert(street.is_available())
	player.time = 12
	assert(not street.is_available())
	player.sandbox_mode = true
	assert(street.is_available())
	player.sandbox_mode = false
	player.money = 100
	player.energy = 20
	player.time = 22
	street.decline_street_client()
	assert(player.money == 100)
	assert(player.energy == 20)
	assert(player.time == 22)
	var manager = gd.get_area_manager("gnh")
	var client = load("res://Scripts/Customer.gd").new()
	client.generate(0)
	client.tier = 0
	client.max_poses = 1
	client.tip = false
	client.sick_chance = 0
	manager.current_sex_success_ratio = 0.0
	manager.promotion_delay = 0
	manager.player_ranking = 0
	manager.promotion_points = 0
	player.sex_partner = client
	player.money = 100
	player.time = 12
	manager.reward_calcualtor(1.0, 1.0, false)
	var hotel_pay = player.money - 100
	player.sex_partner = client
	player.money = 100
	player.time = 12
	manager.reward_calcualtor(0.7, 1.5, true)
	var street_pay = player.money - 100
	assert(abs(street_pay - hotel_pay * 0.7) < 0.001)
	assert(player.time == 13)
	street.forced_random = 0.0
	player.sandbox_mode = false
	player.money = 100
	street.maybe_fine()
	assert(player.money == 80)
	player.sandbox_mode = true
	player.money = 100
	street.maybe_fine()
	assert(player.money == 100)
	var bar_manager = gd.get_node("/root/Game/Areas/BarAreaManagerr")
	var christy = gd.get_entity("christy")
	christy.current_story_index = 0
	christy.current_scene = "BarOutside"
	christy.current_area = int(bar_manager.area_code)
	christy.side_hustle_day = -1
	player.my_area = int(bar_manager.area_code)
	player.my_area_scene = "BarOutside"
	player.sandbox_mode = false
	player.time = 12
	bar_manager.enter_area("BarOutside")
	var bar_scene = bar_manager.get_node("BarOutsideScene")
	bar_scene.show_entities()
	var side_button = bar_scene.get_node("BarOutsideBG/BG/ButtonsContainers/LookIntoAlley")
	var bar_street = bar_scene.get_node("StreetWork")
	bar_street.forced_random = 0.99
	bar_scene.update_side_hustle()
	assert(not side_button.visible)
	player.time = 22
	christy.side_hustle_day = -1
	bar_street.forced_random = 0.0
	bar_scene.update_side_hustle()
	assert(side_button.visible)
	assert(christy.side_hustle_day == player.days)
	bar_street.forced_random = 0.99
	bar_scene.update_side_hustle()
	assert(side_button.visible)
	player.time = 12
	bar_scene.update_side_hustle()
	assert(not side_button.visible)
	player.time = 22
	bar_scene.update_side_hustle()
	assert(not side_button.visible)
	player.sandbox_mode = true
	christy.side_hustle_day = player.days
	bar_street.forced_random = 0.99
	side_button.visible = false
	bar_scene.update_side_hustle()
	assert(side_button.visible)
	side_button.visible = false
	bar_scene.update_side_hustle()
	assert(side_button.visible)
	var seen_before = christy.side_hustle_seen
	var side_scene = load("res://Scenes/Areas/Bar/BarOutside/SideHustleScene.tscn").instance()
	bar_scene.add_child(side_scene)
	side_scene.play()
	side_scene._on_Leave_pressed()
	assert(christy.side_hustle_seen == seen_before + 1)
	player.sandbox_mode = false
	player.time = 22
	player.energy = 20
	player.money = 100
	bar_street.start()
	yield(create_timer(0.2), "timeout")
	var dm = root.get_node("DialogueManager")
	var canvas = dm.get_child(dm.get_child_count() - 1)
	var dialogue = canvas.dialog_node
	dialogue._load_event_at_index(4)
	yield(create_timer(0.2), "timeout")
	dialogue.get_node("TextBubble").skip()
	for button in dialogue.get_node("Options").get_children():
		if button.text == "Decline":
			dialogue.answer_question(button, button.get_meta("event_idx"), button.get_meta("question_idx"))
	yield(create_timer(0.5), "timeout")
	assert(player.money == 100)
	assert(player.energy == 20)
	assert(player.time == 22)
	assert(dm.get_child_count() > 0)
	var decline_canvas = dm.get_child(dm.get_child_count() - 1)
	assert(decline_canvas.dialog_node.dialog_script["metadata"]["name"] == "street_decline")
	dm.end_dialogue()
	dm.restore_world_visibility()
	christy.side_hustle_seen = 4
	christy.side_hustle_day = player.days
	var saved = christy.save()
	christy.side_hustle_seen = 0
	christy.side_hustle_day = -1
	christy.load(saved)
	assert(christy.side_hustle_seen == 4)
	assert(christy.side_hustle_day == player.days)
	var old_save = saved.duplicate(true)
	old_save.erase("side_hustle_seen")
	old_save.erase("side_hustle_day")
	christy.load(old_save)
	assert(christy.side_hustle_seen == 0)
	assert(christy.side_hustle_day == -1)
	street.free()
	print("SMOKE PASS")
	quit()
