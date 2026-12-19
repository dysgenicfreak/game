extends Node

class_name EntityMachine

signal entity_updated

export (String) var guid
export (String) var entity_id

var current_area: int = - 5
var current_scene: String = ""
var current_story_index: = 0
var current_action = "idle"

var character_tasks = [
	
]

var completed_tasks = []
var known_tasks = []


func _ready() -> void :
	if guid == "":
		
		printerr("An Entity with no GUID found - From Entity Machine.gd")
		breakpoint

	
	var my_data = GameData.get_object_data(guid)
	if my_data != null:
		self.load(my_data)

	
	if not is_in_group("savable"):
		add_to_group("savable")
	
	
	GameData.connect("update_time", self, "update_story_events")
	update_story_events()


func update_story_events():
	pass
	

func know_character_task(id: String):
	if not id in known_tasks:
		known_tasks.append(id)
		update_tasks()
		
		var notm = GameData.get_notification_manager()
		if notm == null:
			return
		var notif_label = "Task Added!"
		var icon = GameData.char_icons[entity_id]
		notm.add_label_notification(notif_label, icon)
	
func complete_character_task(id: String):
	if not id in completed_tasks:
		completed_tasks.append(id)
		update_tasks()
		var notm = GameData.get_notification_manager()
		if notm == null:
			return
		var notif_label = "Task completed!"
		var icon = GameData.char_icons[entity_id]
		notm.add_label_notification(notif_label, icon)

func update_tasks():
	
	for task in character_tasks:
		if task["id"] in completed_tasks:
			task["done"] = true
		
		if task["id"] in known_tasks:
			task["known"] = true


func get_guid() -> String:
	return guid


func save() -> Dictionary:
	var data = {}
	data["current_area"] = current_area
	data["current_scene"] = current_scene
	data["current_story_index"] = current_story_index
	data["completed_tasks"] = completed_tasks
	data["known_tasks"] = known_tasks
	return data


func load(data: Dictionary):
	current_area = GameData.read_dict(data, "current_area", - 5)
	current_scene = GameData.read_dict(data, "current_scene", "")
	current_story_index = GameData.read_dict(data, "current_story_index", 0)
	completed_tasks = GameData.read_dict(data, "completed_tasks", [])
	known_tasks = GameData.read_dict(data, "known_tasks", [])
	
	update_tasks()



func move_to(new_area: int, new_scene: String, new_action = "idle"):
	
	if current_area == new_area:
		if current_scene == new_scene:
			return
	current_area = new_area
	current_scene = new_scene
	current_action = new_action
	GameData.save_game()


func set_story_index(new_index: int):
	
	if current_story_index == new_index:
		return
	current_story_index = new_index
	GameData.save_game()


func set_action(action: String):
	current_action = action
	GameData.save_game()
