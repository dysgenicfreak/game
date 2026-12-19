extends SceneTree

func _init():
	var sandbox = OS.get_environment("XDG_DATA_HOME")
	if sandbox.empty() or OS.get_user_data_dir() != sandbox.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox.plus_file(".disposable-test")):
		quit(2)
		return
	call_deferred("exercise")

func exercise():
	var gd = root.get_node("GameData")
	var player = root.get_node("Player")
	gd.save_game(true)
	change_scene("res://Scenes/Game.tscn")
	yield(create_timer(1.2), "timeout")
	var ui = current_scene.get_node("Playtest")
	var rows = ui.get_node("Menu/Rows")
	gd.pause()
	var pause_menu = current_scene.get_node("PauseMenu")
	pause_menu.find_node("TestingButton").emit_signal("pressed")
	assert(paused and ui.get_node("Menu").visible)
	assert(rows.get_node("Jump").disabled)
	var money = player.money
	rows.get_node("GrantRow/Grant").emit_signal("pressed")
	assert(player.money == money)
	rows.get_node("Enable").pressed = true
	rows.get_node("GrantRow/Quantity").value = 50000
	rows.get_node("GrantRow/Grant").emit_signal("pressed")
	assert(player.money == money + 50000)
	var saved = gd.load_game(0)
	assert(saved.player.money == player.money)
	var resources = rows.get_node("GrantRow/Resource")
	resources.select(2)
	player.energy = 1
	rows.get_node("GrantRow/Grant").emit_signal("pressed")
	assert(player.energy == player.MAX_ENERGY)
	resources.select(1)
	var xp = player.xp
	rows.get_node("GrantRow/Grant").emit_signal("pressed")
	assert(player.xp == xp + 50000)
	for i in range(3, resources.get_item_count()):
		if resources.get_item_metadata(i) == gd.SHOP_CODES.FOOD_CHICKEN:
			resources.select(i)
	var count = 0
	for item in player.inventory:
		if item.id == gd.SHOP_CODES.FOOD_CHICKEN:
			count = item.count
	rows.get_node("GrantRow/Grant").emit_signal("pressed")
	var granted = false
	for item in player.inventory:
		if item.id == gd.SHOP_CODES.FOOD_CHICKEN:
			granted = item.count == count + 50000
	assert(granted)
	var picker = rows.get_node("Timeline")
	var index = -1
	for i in range(picker.get_item_count()):
		if picker.get_item_text(i) == "bar_tv_not_fixed":
			index = i
	assert(index >= 0)
	picker.select(index)
	picker.emit_signal("item_selected", index)
	var event = rows.get_node("Event")
	event.select(event.get_item_count() - 1)
	rows.get_node("Jump").emit_signal("pressed")
	yield(create_timer(1.5), "timeout")
	assert(not paused)
	var dm = root.get_node("DialogueManager")
	assert(dm.get_child_count() == 1)
	var dialog = dm.get_child(0).dialog_node
	assert(dialog.dialog_script.events[dialog.dialog_index].text == "I will.")
	print("PLAYTEST PASS")
	quit()
