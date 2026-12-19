class_name Checkpoints
extends Reference

const BUILTIN_PATH = "res://Data/checkpoints.json"
const USER_PATH = "user://checkpoints_user.json"


static func apply_checkpoint(cp: Dictionary) -> String:
	if not (cp.get("player", {}) is Dictionary):
		return "Invalid player checkpoint data."
	if not (cp.get("entities", {}) is Dictionary):
		return "Invalid entity checkpoint data."
	DialogueManager.prepare_for_jump()
	var player_data = Player.save_game()
	var player_changes = cp.get("player", {})
	for key in player_changes.keys():
		player_data[key] = player_changes[key]
	Player.load_game(player_data)
	var entity_changes = cp.get("entities", {})
	for entity_name in entity_changes.keys():
		if not entity_name in GameData.ENTITIES_PATHS:
			return "Unknown entity: " + entity_name
		var entity = GameData.get_entity(entity_name)
		if entity == null:
			return "Entity not found: " + entity_name
		var data = entity.save()
		var changes = entity_changes[entity_name]
		for key in changes.keys():
			data[key] = changes[key]
		entity.load(data)
	DialogueUtil.set_dialgue_definitions()
	GameData.save_game()
	GameData.emit_signal("update_counters")
	GameData.emit_signal("update_time")
	GameData.emit_signal("entity_updated")
	GameData.emit_signal("update_inventory")
	GameData.emit_signal("show_ui", true)
	var area_error = move_to_area(cp.get("area", ""))
	if not area_error.empty():
		return area_error
	var timeline = cp.get("timeline", "")
	if not timeline.empty():
		DialogueManager._start_dialogue(timeline, false, null, int(cp.get("event_index", 0)))
	DialogueManager.restore_world_visibility()
	return ""


static func move_to_area(area) -> String:
	if typeof(area) == TYPE_STRING and area.empty():
		return ""
	var tree = Player.get_tree()
	var numeric = typeof(area) == TYPE_INT or typeof(area) == TYPE_REAL
	if typeof(area) == TYPE_STRING and area.is_valid_integer():
		numeric = true
	if numeric:
		var area_code = int(area)
		for manager in tree.get_nodes_in_group("area_manager"):
			if int(manager.area_code) == area_code:
				Player.my_area = area_code
				var scene = Player.my_area_scene
				if not scene in manager.locations:
					scene = null
				manager.enter_area(scene)
				return ""
	else:
		for manager in tree.get_nodes_in_group("area_manager"):
			if area in manager.locations:
				Player.my_area = int(manager.area_code)
				Player.my_area_scene = area
				manager.enter_area(area)
				return ""
	return "Area not found: " + str(area)


static func load_checkpoints() -> Dictionary:
	var merged = []
	for path in [BUILTIN_PATH, USER_PATH]:
		var result = read_checkpoint_file(path)
		if not result["error"].empty():
			return result
		merged += result["checkpoints"]
	return {"checkpoints": merged, "error": ""}


static func read_checkpoint_file(path: String) -> Dictionary:
	var file = File.new()
	if not file.file_exists(path):
		return {"checkpoints": [], "error": ""}
	if file.open(path, File.READ) != OK:
		return {"checkpoints": [], "error": "Cannot read " + path}
	var text = file.get_as_text()
	file.close()
	var parser = JSON.parse(text)
	if parser.error != OK:
		return {"checkpoints": [], "error": "Invalid checkpoint JSON: " + path}
	if not (parser.result is Array):
		return {"checkpoints": [], "error": "Checkpoint file must contain an array: " + path}
	return {"checkpoints": parser.result, "error": ""}


static func bookmark_current_state(name: String) -> String:
	if name.empty():
		return "Bookmark name is required."
	var existing = read_checkpoint_file(USER_PATH)
	if not existing["error"].empty():
		return existing["error"]
	var entities = {}
	for entity_name in GameData.ENTITIES_PATHS.keys():
		var entity = GameData.get_entity(entity_name)
		if entity != null:
			entities[entity_name] = entity.save()
	var area = Player.my_area_scene
	if area.empty():
		area = Player.my_area
	var checkpoint = {
		"id": DialogicUtil.generate_random_id(),
		"group": "Bookmarks",
		"label": name,
		"description": "",
		"area": area,
		"timeline": "",
		"event_index": 0,
		"player": Player.save_game(),
		"entities": entities,
	}
	var checkpoints = existing["checkpoints"]
	checkpoints.append(checkpoint)
	return write_user_checkpoints(checkpoints)


static func delete_bookmark(id: String) -> String:
	var existing = read_checkpoint_file(USER_PATH)
	if not existing["error"].empty():
		return existing["error"]
	var remaining = []
	var found = false
	for checkpoint in existing["checkpoints"]:
		if checkpoint.get("id", "") == id and checkpoint.get("group", "") == "Bookmarks":
			found = true
		else:
			remaining.append(checkpoint)
	if not found:
		return "Bookmark not found."
	return write_user_checkpoints(remaining)


static func write_user_checkpoints(checkpoints: Array) -> String:
	var file = File.new()
	if file.open(USER_PATH, File.WRITE) != OK:
		return "Cannot write " + USER_PATH
	file.store_line(to_json(checkpoints))
	file.close()
	return ""
