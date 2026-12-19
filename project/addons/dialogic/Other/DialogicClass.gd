extends Node










class_name Dialogic





















static func start(timeline: String, reset_saves: bool = true, dialog_scene_path: String = "res://addons/dialogic/Dialog.tscn", debug_mode: bool = false, use_canvas_instead = true):
	var dialog_scene = load(dialog_scene_path)
	var dialog_node = null
	var canvas_dialog_node = null
	var returned_dialog_node = null
	
	if use_canvas_instead:
		var canvas_dialog_script = load("res://addons/dialogic/Nodes/canvas_dialog_node.gd")
		canvas_dialog_node = canvas_dialog_script.new()
		canvas_dialog_node.set_dialog_node_scene(dialog_scene)
		dialog_node = canvas_dialog_node.dialog_node
	else:
		dialog_node = dialog_scene.instance()
	
	dialog_node.reset_saves = reset_saves
	dialog_node.debug_mode = debug_mode
	
	returned_dialog_node = dialog_node if not canvas_dialog_node else canvas_dialog_node
	
	if not timeline.empty():
		for t in DialogicUtil.get_timeline_list():
			if t["name"] == timeline or t["file"] == timeline:
				dialog_node.timeline = t["file"]
				return returned_dialog_node
		dialog_node.dialog_script = {
			"events": [
				{"event_id": "dialogic_001", 
				"character": "", 
				"portrait": "", 
				"text": "[Dialogic Error] Loading dialog [color=red]" + timeline + "[/color]. It seems like the timeline doesn't exists. Maybe the name is wrong?"
				}]
		}
	return returned_dialog_node








static func start_from_save(initial_timeline: String, dialog_scene_path: String = "res://addons/dialogic/Dialog.tscn", debug_mode: bool = false):
	var current: = get_current_timeline()
	if current.empty():
		current = initial_timeline
	return start(current, false, dialog_scene_path, debug_mode)




static func get_default_definitions() -> Dictionary:
	return DialogicSingleton.get_default_definitions()





static func get_definitions() -> Dictionary:
	return DialogicSingleton.get_definitions()






static func save_definitions():
	
	var err1 = DialogicSingleton.save_definitions()
	var err2 = DialogicSingleton.save_state()

	
	return err1 if err1 != OK else err2



static func set_autosave(save: bool) -> void :
	DialogicSingleton.set_autosave(save);



static func get_autosave() -> bool:
	return DialogicSingleton.get_autosave();



static func reset_saves():
	DialogicSingleton.init(true)










static func get_variable(name: String) -> String:
	return DialogicSingleton.get_variable(name)








static func set_variable(name: String, value) -> void :
	DialogicSingleton.set_variable(name, value)









static func get_glossary(name: String) -> Dictionary:
	return DialogicSingleton.get_glossary(name)








static func set_glossary(name: String, title: String, text: String, extra: String) -> void :
	DialogicSingleton.set_glossary(name, title, text, extra)







static func get_current_timeline() -> String:
	return DialogicSingleton.get_current_timeline()






static func set_current_timeline(new_timeline: String) -> String:
	return DialogicSingleton.set_current_timeline(new_timeline)







static func export () -> Dictionary:
	return DialogicSingleton.export ()







static func import(data: Dictionary) -> void :
	DialogicSingleton.import(data)
