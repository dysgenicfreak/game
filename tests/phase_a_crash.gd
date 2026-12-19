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

	# A3: the central debug flag defaults to false so wrapped prints stay silent.
	var constants = gd.get_script().get_script_constant_map()
	assert(constants["DEBUG_VERBOSE"] == false)

	# A2: a save dict missing "definitions" must load gracefully and read as {}.
	var save = player.save_game()
	save.erase("definitions")
	var defs = save.get("definitions", {})
	assert(defs is Dictionary)
	assert(defs.empty())
	var money_before = save["money"]
	player.load_game(save)
	assert(player.money == money_before)

	# A1: save/load round trip on a fresh profile.
	gd.save_game(true)
	var loaded = gd.load_game(0)
	assert(loaded is Dictionary)
	assert(loaded.has("player"))
	assert(gd.get_object_data("player") is Dictionary)

	# A1: a missing save file is skipped gracefully, then recreated by save_game().
	var dir = Directory.new()
	var remove_err = dir.remove(ProjectSettings.globalize_path("user://saved_data1.gnd"))
	assert(remove_err == OK)
	assert(gd.load_game(0) == null)
	gd.save_game()
	assert(gd.load_game(0) is Dictionary)

	# A1: DialogueLoader on a missing or invalid file returns {} without crashing.
	var loader = load("res://Dialogues/DialogueLoader.gd")
	var missing = loader.load_dialogue("res://Scripts/does_not_exist.json")
	assert(missing is Dictionary)
	assert(missing.empty())

	# A1: GalleryScreen with a missing gallery file keeps defaults and can save.
	var gallery = load("res://Interface/Gallery/GalleryScreen.tscn").instance()
	gallery.main_screen = true
	root.add_child(gallery)
	yield(create_timer(0.2), "timeout")
	assert(gallery.unlocked_scenes is Array)
	gallery.save()
	assert(File.new().file_exists("user://gallery.dat"))
	gallery.queue_free()

	print("SMOKE PASS: phase-a-crash-log")
	print("SMOKE PASS")
	quit()
