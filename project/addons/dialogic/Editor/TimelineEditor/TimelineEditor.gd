tool
extends HSplitContainer

var editor_reference
var timeline_name: String = ""
var timeline_file: String = ""
var current_timeline: Dictionary = {}

onready var master_tree = get_node("../MasterTreeContainer/MasterTree")
onready var timeline = $TimelineArea / TimeLine
onready var events_warning = $ScrollContainer / EventContainer / EventsWarning

var hovered_item = null
var selected_style: StyleBoxFlat = load("res://addons/dialogic/Editor/Events/styles/selected_styleboxflat.tres")
var selected_style_text: StyleBoxFlat = load("res://addons/dialogic/Editor/Events/styles/selected_styleboxflat_text_event.tres")
var selected_style_template: StyleBoxFlat = load("res://addons/dialogic/Editor/Events/styles/selected_styleboxflat_template.tres")
var saved_style: StyleBoxFlat
var selected_items: Array = []

var event_scenes: Dictionary = {}

var moving_piece = null
var piece_was_dragged = false

signal selection_updated


func _ready():
	var modifier = ""
	var _scale = get_constant("inspector_margin", "Editor")
	_scale = _scale * 0.125
	$ScrollContainer.rect_min_size.x = 180
	if _scale == 1.25:
		modifier = "-1.25"
		$ScrollContainer.rect_min_size.x = 200
	if _scale == 1.5:
		modifier = "-1.25"
		$ScrollContainer.rect_min_size.x = 200
	if _scale == 1.75:
		modifier = "-1.25"
		$ScrollContainer.rect_min_size.x = 390
	if _scale == 2:
		modifier = "-2"
		$ScrollContainer.rect_min_size.x = 390
	
	
	for b in $ScrollContainer / EventContainer.get_children():
		if b is Button:
			if b.name == "Question":
				b.connect("pressed", self, "_on_ButtonQuestion_pressed", [])
			elif b.name == "Condition":
				b.connect("pressed", self, "_on_ButtonCondition_pressed", [])
			else:
				b.connect("pressed", self, "_create_event_button_pressed", [b.name])
	
	var style = $TimelineArea.get("custom_styles/bg")
	style.set("bg_color", get_color("dark_color_1", "Editor"))


func _process(delta):
	if moving_piece != null:
		var current_position = get_global_mouse_position()
		var node_position = moving_piece.rect_global_position.y
		var height = get_block_height(moving_piece)
		var up_offset = get_block_height(get_block_above(moving_piece))
		var down_offset = get_block_height(get_block_below(moving_piece))
		if up_offset != null:
			up_offset = (up_offset / 2) + 5
			if current_position.y < node_position - up_offset:
				move_block(moving_piece, "up")
				piece_was_dragged = true
		if down_offset != null:
			down_offset = height + (down_offset / 2) + 5
			if current_position.y > node_position + down_offset:
				move_block(moving_piece, "down")
				piece_was_dragged = true


func _on_event_block_gui_input(event, item: Node):
	if event is InputEventMouseButton and event.button_index == 1:
		if ( not event.is_pressed()):
			if ( not piece_was_dragged and moving_piece != null):
				pass
			if (moving_piece != null):
				indent_events()
			moving_piece = null
		elif event.is_pressed():
			moving_piece = item
			if not _is_item_selected(item):
				
				piece_was_dragged = true
			else:
				piece_was_dragged = false
			select_item(item)







func _input(event):
	
	
	
	
	
	if get_focus_owner() is TextEdit:
		return
		
	if (event is InputEventKey and event is InputEventWithModifiers and is_visible_in_tree()):
		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == false
			and event.scancode == KEY_UP
			and event.echo == false
		):
			
			if (len(selected_items) == 1):
				var prev = max(0, selected_items[0].get_index() - 1)
				var prev_node = timeline.get_child(prev)
				if (prev_node != selected_items[0]):
					selected_items = []
					select_item(prev_node)
				get_tree().set_input_as_handled()

			
		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == false
			and event.scancode == KEY_DOWN
			and event.echo == false
		):
			
			if (len(selected_items) == 1):
				var next = min(timeline.get_child_count() - 1, selected_items[0].get_index() + 1)
				var next_node = timeline.get_child(next)
				if (next_node != selected_items[0]):
					selected_items = []
					select_item(next_node)
				get_tree().set_input_as_handled()
			
		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == false
			and event.scancode == KEY_DELETE
			and event.echo == false
		):
			if (len(selected_items) != 0):
				delete_selected_events()
				get_tree().set_input_as_handled()
			
		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == true
			and event.scancode == KEY_T
			and event.echo == false
		):
			var new_text = create_event("TextEvent")
			select_item(new_text, false)
			indent_events()
			get_tree().set_input_as_handled()
			
		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == true
			and event.scancode == KEY_A
			and event.echo == false
		):
			if (len(selected_items) != 0):
				select_all_items()
			get_tree().set_input_as_handled()
		
		
		if (event.pressed
			and event.alt == false
			and event.shift == true
			and event.control == true
			and event.scancode == KEY_A
			and event.echo == false
		):
			if (len(selected_items) != 0):
				deselect_all_items()
			get_tree().set_input_as_handled()
		
		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == true
			and event.scancode == KEY_C
			and event.echo == false
		):
			copy_selected_events()
			get_tree().set_input_as_handled()
		
		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == true
			and event.scancode == KEY_V
			and event.echo == false
		):
			paste_events()
			get_tree().set_input_as_handled()
		
		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == true
			and event.scancode == KEY_X
			and event.echo == false
		):
			cut_selected_events()
			get_tree().set_input_as_handled()

		
		if (event.pressed
			and event.alt == false
			and event.shift == false
			and event.control == true
			and event.scancode == KEY_D
			and event.echo == false
		):
			
			if len(selected_items) > 0:
				copy_selected_events()
				selected_items = [selected_items[ - 1]]
				paste_events()
			get_tree().set_input_as_handled()

func _unhandled_key_input(event):
	if (event is InputEventWithModifiers):
		
		if (event.pressed
			and event.alt == true
			and event.shift == false
			and event.control == false
			and event.scancode == KEY_UP
			and event.echo == false
		):
			
			if (len(selected_items) == 1):
				move_block(selected_items[0], "up")
				indent_events()
				get_tree().set_input_as_handled()
			
		
		if (event.pressed
			and event.alt == true
			and event.shift == false
			and event.control == false
			and event.scancode == KEY_DOWN
			and event.echo == false
		):
			
			if (len(selected_items) == 1):
				move_block(selected_items[0], "down")
				indent_events()
				get_tree().set_input_as_handled()





func delete_selected_events():
	
	if len(selected_items) == 0:
		return
	
	
	var next = min(timeline.get_child_count() - 1, selected_items[ - 1].get_index() + 1)
	var next_node = timeline.get_child(next)
	if _is_item_selected(next_node):
		next_node = null
	
	for event in selected_items:
		event.get_parent().remove_child(event)
		event.queue_free()
	
	
	if (next_node != null):
		select_item(next_node, false)
	else:
		if (timeline.get_child_count() > 0):
			next_node = timeline.get_child(max(0, timeline.get_child_count() - 1))
			if (next_node != null):
				select_item(next_node, false)
		else:
			deselect_all_items()
	
	indent_events()

func cut_selected_events():
	copy_selected_events()
	delete_selected_events()

func copy_selected_events():
	if len(selected_items) == 0:
		return
	var event_copy_array = []
	for item in selected_items:
		event_copy_array.append(item.event_data)
	
	OS.clipboard = JSON.print(
		{
			"events": event_copy_array, 
			"dialogic_version": editor_reference.version_string, 
			"project_name": ProjectSettings.get_setting("application/config/name")
		})

func paste_events():
	var clipboard_parse = JSON.parse(OS.clipboard).result
	
	if typeof(clipboard_parse) == TYPE_DICTIONARY:
		if clipboard_parse.has("dialogic_version"):
			if clipboard_parse["dialogic_version"] != editor_reference.version_string:
				print("[D] Be careful when copying from older versions!")
		if clipboard_parse.has("project_name"):
			if clipboard_parse["project_name"] != ProjectSettings.get_setting("application/config/name"):
				print("[D] Be careful when copying from another project!")
		if clipboard_parse.has("events"):
			var event_list = clipboard_parse["events"]
			if len(selected_items) > 0:
				event_list.invert()
			
			var new_items = []
			for item in event_list:
				if typeof(item) == TYPE_DICTIONARY and item.has("event_id"):
					new_items.append(add_event_by_id(item["event_id"], item))
			selected_items = new_items
			sort_selection()
			visual_update_selection()
			indent_events()






func _is_item_selected(item: Node):
	return item in selected_items

func select_item(item: Node, multi_possible: bool = true):
	if item == null:
		return

	if Input.is_key_pressed(KEY_CONTROL) and multi_possible:
		
		if _is_item_selected(item):
			selected_items.erase(item)
		else:
			selected_items.append(item)
	elif Input.is_key_pressed(KEY_SHIFT) and multi_possible:
		
		if len(selected_items) == 0:
			selected_items = [item]
		else:
			var index = selected_items[ - 1].get_index()
			var goal_idx = item.get_index()
			while true:
				if index < goal_idx: index += 1
				else: index -= 1
				if not timeline.get_child(index) in selected_items:
					selected_items.append(timeline.get_child(index))
				
				if index == goal_idx:
					break
	else:
		if len(selected_items) == 1:
			if _is_item_selected(item):
				selected_items.erase(item)
			else:
				selected_items = [item]
		else:
			selected_items = [item]
	
	sort_selection()
	
	visual_update_selection()


func visual_update_selection():
	for item in timeline.get_children():
		item.visual_deselect()
	for item in selected_items:
		item.visual_select()


func sort_selection():
	selected_items.sort_custom(self, "custom_sort_selection")


func custom_sort_selection(item1, item2):
	return item1.get_index() < item2.get_index()


func select_all_items():
	selected_items = []
	for event in timeline.get_children():
		selected_items.append(event)
	visual_update_selection()

func deselect_all_items():
	selected_items = []
	visual_update_selection()






func _on_event_options_action(action: String, item: Node):
	
	if action == "remove":
		if len(selected_items) != 1 or (len(selected_items) == 1 and selected_items[0] != item):
			select_item(item, false)
		delete_selected_events()
	else:
		move_block(item, action)
	indent_events()

func delete_event(event):
	event.get_parent().remove_child(event)
	event.queue_free()






func _create_event_button_pressed(button_name):
	select_item(create_event(button_name))
	indent_events()


func _on_ButtonQuestion_pressed() -> void :
	if len(selected_items) != 0:
		
		
		create_event("EndBranch", {"no-data": true}, true)
		create_event("Choice", {"no-data": true}, true)
		create_event("Choice", {"no-data": true}, true)
		create_event("Question", {"no-data": true}, true)
	else:
		create_event("Question", {"no-data": true}, true)
		create_event("Choice", {"no-data": true}, true)
		create_event("Choice", {"no-data": true}, true)
		create_event("EndBranch", {"no-data": true}, true)


func _on_ButtonCondition_pressed() -> void :
	if len(selected_items) != 0:
		
		
		create_event("EndBranch", {"no-data": true}, true)
		create_event("Condition", {"no-data": true}, true)
	else:
		create_event("Condition", {"no-data": true}, true)
		create_event("EndBranch", {"no-data": true}, true)






func create_drag_and_drop_event(scene: String):
	var index = get_index_under_cursor()
	var piece = create_event(scene)
	timeline.move_child(piece, index)
	moving_piece = piece
	piece_was_dragged = true
	set_event_ignore_save(piece, true)
	select_item(piece)
	return piece

func drop_event():
	if moving_piece != null:
		set_event_ignore_save(moving_piece, false)
		moving_piece = null
		piece_was_dragged = false
		indent_events()

func cancel_drop_event():
	if moving_piece != null:
		moving_piece = null
		piece_was_dragged = false
		delete_selected_events()
		deselect_all_items()







func create_event(scene: String, data: Dictionary = {"no-data": true}, indent: bool = false):
	var piece = load("res://addons/dialogic/Editor/Events/" + scene + ".tscn").instance()
	piece.editor_reference = editor_reference
	
	if data.has("no-data") == false:
		piece.event_data = data
	
	if len(selected_items) != 0:
		timeline.add_child_below_node(selected_items[0], piece)
	else:
		timeline.add_child(piece)
	

	piece.connect("option_action", self, "_on_event_options_action", [piece])
	piece.connect("gui_input", self, "_on_event_block_gui_input", [piece])
	events_warning.visible = false
	
	if indent:
		indent_events()
	return piece

func load_timeline(filename: String):
	clear_timeline()
	timeline_file = filename
	
	var data = DialogicResources.get_timeline_json(filename)
	if data["metadata"].has("name"):
		timeline_name = data["metadata"]["name"]
	else:
		timeline_name = data["metadata"]["file"]
	data = data["events"]
	for i in data:
		add_event_by_id(i["event_id"], i)
	
	if data.size() < 1:
		events_warning.visible = true
	else:
		events_warning.visible = false
		indent_events()
		


func add_event_by_id(event_id, event_data):
	match event_id:
		
		
		"dialogic_001":
			return create_event("TextEvent", event_data)
		
		"dialogic_002":
			return create_event("CharacterJoin", event_data)
		
		"dialogic_003":
			return create_event("CharacterLeave", event_data)
		
		
		
		"dialogic_010":
			return create_event("Question", event_data)
		
		"dialogic_011":
			return create_event("Choice", event_data)
		
		"dialogic_012":
			return create_event("Condition", event_data)
		
		"dialogic_013":
			return create_event("EndBranch", event_data)
		
		"dialogic_014":
			return create_event("SetValue", event_data)
		
		
		
		"dialogic_020":
			return create_event("ChangeTimeline", event_data)
		
		"dialogic_021":
			return create_event("ChangeBackground", event_data)
		
		"dialogic_022":
			return create_event("CloseDialog", event_data)
		
		"dialogic_023":
			return create_event("WaitSeconds", event_data)
		
		"dialogic_024":
			return create_event("SetTheme", event_data)
		
		"dialogic_025":
			return create_event("SetGlossary", event_data)
		
		
		
		"dialogic_030":
			return create_event("AudioEvent", event_data)
		
		"dialogic_031":
			return create_event("BackgroundMusic", event_data)
		
		
		
		"dialogic_040":
			return create_event("EmitSignal", event_data)
		
		"dialogic_041":
			return create_event("ChangeScene", event_data)
		
		"dialogic_042":
			return create_event("CallNode", event_data)

func clear_timeline():
	deselect_all_items()
	for event in timeline.get_children():
		event.free()






func get_block_above(block):
	var block_index = block.get_index()
	var item = null
	if block_index > 0:
		item = timeline.get_child(block_index - 1)
	return item

func get_block_below(block):
	var block_index = block.get_index()
	var item = null
	if block_index < timeline.get_child_count() - 1:
		item = timeline.get_child(block_index + 1)
	return item

func get_block_height(block):
	if block != null:
		return block.rect_size.y
	else:
		return null

func get_index_under_cursor():
	var current_position = get_global_mouse_position()
	var top_pos = 0
	for i in range(timeline.get_child_count()):
		var c = timeline.get_child(i)
		if c.rect_global_position.y < current_position.y:
			top_pos = i
	return top_pos



func move_block(block, direction):
	var block_index = block.get_index()
	if direction == "up":
		if block_index > 0:
			timeline.move_child(block, block_index - 1)
			return true
	if direction == "down":
		timeline.move_child(block, block_index + 1)
		return true
	return false







func create_timeline():
	timeline_file = "timeline-" + str(OS.get_unix_time()) + ".json"
	var timeline = {
		"events": [], 
		"metadata": {
			"dialogic-version": editor_reference.version_string, 
			"file": timeline_file
		}
	}
	DialogicResources.set_timeline(timeline)
	return timeline


func generate_save_data():
	var info_to_save = {
		"metadata": {
			"dialogic-version": editor_reference.version_string, 
			"name": timeline_name, 
			"file": timeline_file
		}, 
		"events": []
	}
	for event in timeline.get_children():
		
		
		if not get_event_ignore_save(event) and event.is_queued_for_deletion() == false:
			info_to_save["events"].append(event.event_data)
	return info_to_save


func set_event_ignore_save(event: Node, ignore: bool):
	event.ignore_save = ignore
	

func get_event_ignore_save(event: Node) -> bool:
	return event.ignore_save


func save_timeline() -> void :
	if timeline_file != "":
		var info_to_save = generate_save_data()
		DialogicResources.set_timeline(info_to_save)
		







func indent_events() -> void :
	var indent: int = 0
	var starter: bool = false
	var event_list: Array = timeline.get_children()
	var question_index: int = 0
	var question_indent = {}
	if event_list.size() < 2:
		return
	
	for event in event_list:
		var indent_node
		
		event.set_indent(0)
		
	
	for event in event_list:
		
		
		if ( not "event_data" in event):
			continue
		
		
		if event.event_data["event_id"] == "dialogic_011":
			if question_index > 0:
				indent = question_indent[question_index] + 1
				starter = true
		elif event.event_data["event_id"] == "dialogic_010" or event.event_data["event_id"] == "dialogic_012":
			indent += 1
			starter = true
			question_index += 1
			question_indent[question_index] = indent
		elif event.event_data["event_id"] == "dialogic_013":
			if question_indent.has(question_index):
				indent = question_indent[question_index]
				indent -= 1
				question_index -= 1
				if indent < 0:
					indent = 0

		if indent > 0:
			
			if starter:
				event.set_indent(indent - 1)
			else:
				event.set_indent(indent)
		starter = false


func fold_all_nodes():
	for event in timeline.get_children():
		event.set_expanded(false)


func unfold_all_nodes():
	for event in timeline.get_children():
		event.set_expanded(true)
