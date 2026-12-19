extends CanvasLayer

onready var rows = $Menu/Rows
onready var timeline = $Menu/Rows/Timeline
onready var event = $Menu/Rows/Event
onready var resource = $Menu/Rows/GrantRow/Resource
onready var checkpoint_list = $Menu/Rows/Checkpoints
var paused_by_menu = false
var selected_checkpoint = {}
var checkpoint_engine = null


func _ready():
	checkpoint_engine = load("res://Scripts/Checkpoints.gd")
	_set_enabled(false)
	_toggle_advanced(false)
	rows.get_node("CheckpointButtons/DeleteBookmark").disabled = true


func _input(key):
	if key is InputEventKey and key.pressed and not key.echo and key.control and key.scancode == KEY_F10:
		if $Menu.visible:
			$Menu.hide()
		elif not get_tree().paused:
			open_menu()
		get_tree().set_input_as_handled()


func open_menu():
	if $Menu.visible or get_tree().paused:
		return
	_reload_checkpoints()
	if resource.get_item_count() == 0:
		for entry in DialogicUtil.get_sorted_timeline_list():
			timeline.add_item(entry.name)
			timeline.set_item_metadata(timeline.get_item_count() - 1, entry.file)
		if timeline.get_item_count() > 0:
			_show_events(0)
		for name in ["Cash", "XP", "Energy"]:
			resource.add_item(name)
		for code in GameData.shop_items:
			if int(code) != GameData.SHOP_CODES.ITEM_EMPTY:
				var item = load(GameData.shop_items[code])
				resource.add_item(item.item_name)
				resource.set_item_metadata(resource.get_item_count() - 1, int(code))
	paused_by_menu = true
	get_tree().paused = true
	$Menu.popup_centered()


func _closed():
	if paused_by_menu:
		get_tree().paused = false
		paused_by_menu = false


func _exit_tree():
	if paused_by_menu:
		get_tree().paused = false


func _set_enabled(enabled):
	rows.get_node("Jump").disabled = not enabled
	rows.get_node("CheckpointButtons/CheckpointJump").disabled = not enabled or selected_checkpoint.empty()
	rows.get_node("CheckpointButtons/Bookmark").disabled = not enabled
	rows.get_node("CheckpointButtons/DeleteBookmark").disabled = not enabled or selected_checkpoint.empty() or selected_checkpoint.get("group", "") != "Bookmarks"
	rows.get_node("GrantRow/Grant").disabled = not enabled
	rows.get_node("GrantRow/SetEnergyMax").disabled = not enabled
	rows.get_node("GrantRow/SetEnergyZero").disabled = not enabled


func _reload_checkpoints():
	checkpoint_list.clear()
	selected_checkpoint = {}
	rows.get_node("Description").text = ""
	rows.get_node("CheckpointButtons/DeleteBookmark").disabled = true
	var result = checkpoint_engine.load_checkpoints()
	if not result["error"].empty():
		rows.get_node("Status").text = result["error"]
		_set_enabled(rows.get_node("Enable").pressed)
		return
	var current_group = ""
	for checkpoint in result["checkpoints"]:
		var group = checkpoint.get("group", "")
		if group != current_group:
			current_group = group
			checkpoint_list.add_item(group, null, false)
		var index = checkpoint_list.get_item_count()
		checkpoint_list.add_item(checkpoint.get("label", checkpoint.get("id", "")), null, true)
		checkpoint_list.set_item_metadata(index, checkpoint)
	_set_enabled(rows.get_node("Enable").pressed)


func _on_checkpoint_selected(index):
	if index < 0:
		selected_checkpoint = {}
	else:
		var metadata = checkpoint_list.get_item_metadata(index)
		if metadata is Dictionary:
			selected_checkpoint = metadata
		else:
			selected_checkpoint = {}
	if selected_checkpoint.empty():
		rows.get_node("Description").text = ""
		rows.get_node("CheckpointButtons/DeleteBookmark").disabled = true
	else:
		rows.get_node("Description").text = selected_checkpoint.get("description", "")
		rows.get_node("CheckpointButtons/DeleteBookmark").disabled = selected_checkpoint.get("group", "") != "Bookmarks"
	_set_enabled(rows.get_node("Enable").pressed)


func _toggle_advanced(pressed):
	for path in ["TimelineLabel", "Timeline", "Event", "Jump"]:
		rows.get_node(path).visible = pressed


func _show_events(index):
	event.clear()
	if index < 0 or index >= timeline.get_item_count():
		return
	var events = DialogicResources.get_timeline_json(timeline.get_item_metadata(index)).get("events", [])
	for i in range(events.size()):
		var entry = events[i]
		var label = str(entry.get("text", entry.get("choice", entry.get("question", entry.get("event_id", "Event")))))
		event.add_item("%d. %s" % [i + 1, label.replace("\n", " ").left(55)])


func _jump():
	if not rows.get_node("Enable").pressed or timeline.selected < 0 or event.selected < 0:
		rows.get_node("Status").text = "Enable cheats and select a timeline event."
		return
	var file = timeline.get_item_metadata(timeline.selected)
	var index = event.selected
	$Menu.hide()
	DialogueManager.prepare_for_jump()
	DialogueManager._start_dialogue(file, false, null, index)
	DialogueManager.restore_world_visibility()


func _jump_checkpoint():
	if not rows.get_node("Enable").pressed:
		rows.get_node("Status").text = "Enable cheats first."
		return
	if selected_checkpoint.empty():
		rows.get_node("Status").text = "Select a checkpoint."
		return
	var error = checkpoint_engine.apply_checkpoint(selected_checkpoint)
	if not error.empty():
		rows.get_node("Status").text = error
		return
	rows.get_node("Status").text = "Applied " + selected_checkpoint.get("label", "checkpoint") + "."
	$Menu.hide()


func _bookmark_requested():
	$BookmarkDialog/Name.text = ""
	$BookmarkDialog.popup_centered()


func _bookmark_confirmed():
	var name = $BookmarkDialog/Name.text.strip_edges()
	if name.empty():
		rows.get_node("Status").text = "Bookmark name is required."
		return
	var error = checkpoint_engine.bookmark_current_state(name)
	if not error.empty():
		rows.get_node("Status").text = error
		return
	_reload_checkpoints()
	rows.get_node("Status").text = "Bookmark saved: " + name


func _delete_bookmark():
	if selected_checkpoint.empty() or selected_checkpoint.get("group", "") != "Bookmarks":
		rows.get_node("Status").text = "Select a bookmark to delete."
		return
	var error = checkpoint_engine.delete_bookmark(selected_checkpoint.get("id", ""))
	if not error.empty():
		rows.get_node("Status").text = error
		return
	_reload_checkpoints()
	rows.get_node("Status").text = "Bookmark deleted."


func _set_energy_max():
	if not rows.get_node("Enable").pressed:
		return
	Player.energy = Player.MAX_ENERGY
	GameData.emit_signal("update_counters")
	GameData.save_game()
	rows.get_node("Status").text = "Energy set to max."


func _set_energy_zero():
	if not rows.get_node("Enable").pressed:
		return
	Player.energy = 0
	GameData.emit_signal("update_counters")
	GameData.save_game()
	rows.get_node("Status").text = "Energy set to 0."


func _grant():
	if not rows.get_node("Enable").pressed:
		return
	var amount = int(rows.get_node("GrantRow/Quantity").value)
	match resource.selected:
		0:
			Player.money += amount
		1:
			Player.xp += amount
		2:
			Player.energy = min(Player.energy + amount, Player.MAX_ENERGY)
		_:
			if not Player.add_inventory_item(resource.get_item_metadata(resource.selected), amount):
				rows.get_node("Status").text = "Inventory is full."
				return
			GameData.emit_signal("update_inventory")
	GameData.emit_signal("update_counters")
	GameData.save_game()
	rows.get_node("Status").text = "Saved to slot %d." % (GameData.load_index + 1)
