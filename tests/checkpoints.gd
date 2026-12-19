extends SceneTree

func _init():
	var sandbox_dir = OS.get_environment("XDG_DATA_HOME")
	if sandbox_dir.empty() or OS.get_user_data_dir() != sandbox_dir.plus_file("GoodNightHotel") or not File.new().file_exists(sandbox_dir.plus_file(".disposable-test")):
		printerr("Use a disposable XDG_DATA_HOME as documented in MISTRAL_HANDOVER.md.")
		quit(2)
		return
	call_deferred("exercise")


func read_save(gd):
	var file = File.new()
	var error = file.open(gd.saved_files[gd.load_index], File.READ)
	assert(error == OK)
	var data = parse_json(file.get_line())
	file.close()
	return data


func exercise():
	var checkpoint_engine = load("res://Scripts/Checkpoints.gd")
	var gd = root.get_node("GameData")
	gd.save_game(true)
	change_scene("res://Scenes/Game.tscn")
	yield(create_timer(1.2), "timeout")
	var result = checkpoint_engine.load_checkpoints()
	assert(result["error"].empty(), result["error"])
	var dialog_probe = load("res://addons/dialogic/Nodes/dialog_node.gd").new()
	var caught = dialog_probe.find_catch_up_events([
		{"event_id": "dialogic_021", "background": "first"},
		{"event_id": "dialogic_031", "file": "first_music"},
		{"event_id": "dialogic_021", "background": "second"},
		{"event_id": "dialogic_030", "file": "last_audio"},
	])
	assert(caught.size() == 2)
	assert(caught[0]["background"] == "second")
	assert(caught[1]["event_id"] == "dialogic_030")
	dialog_probe.free()
	var count = 0
	for checkpoint in result["checkpoints"]:
		if checkpoint.get("group", "") != "Story":
			continue
		count += 1
		var error = checkpoint_engine.apply_checkpoint(checkpoint)
		assert(error.empty(), error)
		yield(create_timer(0.6), "timeout")
		assert(not paused)
		assert(root.get_node("Game").visible)
		assert(root.get_node("Game/Areas").visible)
		for entity_name in checkpoint["entities"].keys():
			var entity = gd.get_entity(entity_name)
			assert(entity != null)
			var actual = entity.save()
			for key in checkpoint["entities"][entity_name].keys():
				assert(actual[key] == checkpoint["entities"][entity_name][key], "Entity field mismatch: " + entity_name + "/" + key)
		var saved = read_save(gd)
		for key in checkpoint["player"].keys():
			assert(saved["player"][key] == checkpoint["player"][key], "Saved player field mismatch: " + key)
		for entity_name in checkpoint["entities"].keys():
			var entity = gd.get_entity(entity_name)
			var entity_saved = saved[entity.get_guid()]
			for key in checkpoint["entities"][entity_name].keys():
				assert(entity_saved[key] == checkpoint["entities"][entity_name][key], "Saved entity field mismatch: " + entity_name + "/" + key)
		if not checkpoint["timeline"].empty() and int(checkpoint["event_index"]) > 0:
			var dialogue_manager = root.get_node("DialogueManager")
			assert(dialogue_manager.get_child_count() > 0)
			var canvas = dialogue_manager.get_child(dialogue_manager.get_child_count() - 1)
			assert(canvas.dialog_node.get_node_or_null("Background") != null)
	assert(count == 7)
	var bookmark_error = checkpoint_engine.bookmark_current_state("Test bookmark")
	assert(bookmark_error.empty(), bookmark_error)
	var merged = checkpoint_engine.load_checkpoints()
	var bookmark_id = ""
	for checkpoint in merged["checkpoints"]:
		if checkpoint.get("group", "") == "Bookmarks" and checkpoint.get("label", "") == "Test bookmark":
			bookmark_id = checkpoint["id"]
	assert(not bookmark_id.empty())
	bookmark_error = checkpoint_engine.delete_bookmark(bookmark_id)
	assert(bookmark_error.empty(), bookmark_error)
	merged = checkpoint_engine.load_checkpoints()
	for checkpoint in merged["checkpoints"]:
		assert(checkpoint.get("id", "") != bookmark_id)
	var ui = current_scene.get_node("Playtest")
	ui.open_menu()
	assert(ui.checkpoint_list.get_item_count() > 1)
	assert(not ui.checkpoint_list.is_item_selectable(0))
	ui.rows.get_node("Enable").pressed = true
	ui._set_enabled(true)
	ui._on_checkpoint_selected(1)
	assert(not ui.rows.get_node("CheckpointButtons/CheckpointJump").disabled)
	ui._bookmark_requested()
	assert(ui.get_node("BookmarkDialog").visible)
	ui.get_node("BookmarkDialog").hide()
	ui.get_node("Menu").hide()
	print("SMOKE PASS")
	quit()
