extends CanvasLayer

onready var rows = $Menu/Rows
onready var timeline = $Menu/Rows/Timeline
onready var event = $Menu/Rows/Event
onready var resource = $Menu/Rows/GrantRow/Resource
var paused_by_menu = false

func _ready():
	_set_enabled(false)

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
	rows.get_node("GrantRow/Grant").disabled = not enabled

func _show_events(index):
	event.clear()
	var events = DialogicResources.get_timeline_json(timeline.get_item_metadata(index)).get("events", [])
	for i in range(events.size()):
		var entry = events[i]
		var label = str(entry.get("text", entry.get("choice", entry.get("question", entry.get("event_id", "Event")))))
		event.add_item("%d. %s" % [i + 1, label.replace("\n", " ").left(55)])

func _jump():
	if not rows.get_node("Enable").pressed or event.selected < 0:
		return
	var file = timeline.get_item_metadata(timeline.selected)
	var index = event.selected
	$Menu.hide()
	for child in DialogueManager.get_children():
		DialogueManager.remove_child(child)
		child.queue_free()
	DialogueManager._start_dialogue(file, false, null, index)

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
