extends SceneTree


func _init():
	var sandbox_dir = OS.get_environment("XDG_DATA_HOME")
	if sandbox_dir.empty() or OS.get_user_data_dir() != sandbox_dir.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox_dir.plus_file(".disposable-test")):
		printerr("Use a disposable XDG_DATA_HOME as documented in MISTRAL_HANDOVER.md.")
		quit(2)
		return
	call_deferred("exercise")


func exercise():
	var gd = root.get_node("GameData")
	var player = root.get_node("Player")
	gd.save_game(true)
	change_scene("res://Scenes/Game.tscn")
	yield(create_timer(1.2), "timeout")
	var phone = current_scene.get_node("Interface/StatsContainer/InterfaceWindows/PhoneUI")
	var screen = phone.get_node("Screen")
	var preferences = screen.get_node("Preferences")
	var app = screen.get_node("MainScreen/VBoxContainer/CenterContainer/AppsContainer/PreferencesApp")
	assert(app.visible)
	screen._on_Preferences_pressed()
	assert(preferences.visible)
	var toggle = preferences.get_node("VBoxContainer/CenterContainer/VBoxContainer/SandboxMode")
	toggle.pressed = true
	toggle.emit_signal("toggled", true)
	assert(player.sandbox_mode)
	var saved = gd.load_game(0)
	assert(saved["player"]["sandbox_mode"])
	assert(player.sandbox_mode)
	var old_save = player.save_game()
	old_save.erase("sandbox_mode")
	old_save.erase("partner_weights")
	player.load_game(old_save)
	assert(not player.sandbox_mode)
	var expected_weights = {"0": 1, "1": 1, "2": 1, "3": 1, "4": 1}
	assert(player.partner_weights.size() == expected_weights.size())
	for key in expected_weights.keys():
		assert(player.partner_weights.has(key))
		assert(player.partner_weights[key] == expected_weights[key])
	var fresh = player.new_game_data()
	assert(not fresh["sandbox_mode"])
	assert(fresh["partner_weights"].size() == expected_weights.size())
	for key in expected_weights.keys():
		assert(fresh["partner_weights"][key] == expected_weights[key])
	var appearance = preferences.get_node("VBoxContainer/CenterContainer/VBoxContainer/AppearanceScroll/AppearanceContainer")
	assert(appearance.get_node("AppearanceCaption") != null)
	for i in range(5):
		var row = appearance.get_node("ToneRow" + str(i))
		assert(row.get_node("Swatch").color == Color(player.sex_partner.skins[i]))
		var selector = row.get_node("ToneSelector")
		assert(selector.get_item_count() == 4)
		assert(selector.get_selected_id() == 1)
		assert(row.get_node("Chance").text == "20.0%")
	var favorite_selector = appearance.get_node("ToneRow2/ToneSelector")
	favorite_selector.select(3)
	favorite_selector.emit_signal("item_selected", 3)
	assert(player.partner_weights["2"] == 8.0)
	assert(appearance.get_node("ToneRow2/Chance").text == "66.7%")
	var saved_appearance = gd.load_game(0)
	assert(saved_appearance["player"]["partner_weights"]["2"] == 8.0)
	appearance.get_node("ResetToNormal").emit_signal("pressed")
	for i in range(5):
		assert(player.partner_weights[str(i)] == 1.0)
		assert(appearance.get_node("ToneRow" + str(i) + "/Chance").text == "20.0%")
	print("SMOKE PASS")
	quit()
