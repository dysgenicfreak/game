extends Node2D

onready var map_button = get_tree().current_scene.find_node("MapButton")
export (int) var payrate = 8
export (float) var open_time = 8
export (float) var close_time = 24

var working: = false setget set_working
var worked_today: = false setget set_worked

func _ready():
	GameData.connect("day_started", self, "_on_day_started")
	

func init():
	
	for part in get_tree().get_nodes_in_group("work_button"):
		if get_parent().is_a_parent_of(part):
			
			if Player.energy < part.cost:
				part.disabled = true
			elif ((close_time - Player.time < part.work_hours) or (working) or (worked_today)):
				part.disabled = true
			else:
				part.disabled = false
			
			
	
	hide_buttons()


func set_working(w: bool):
	working = w
	map_button.disabled = working


func set_worked(w: bool):
	worked_today = w


func save() -> Dictionary:
	var dict = {}
	dict["worked_today"] = worked_today
	return dict;

func load(data: Dictionary):
	worked_today = data["worked_today"]
	
	init()

func get_guid():
	var n = find_node("GUID")
	assert (n != null)
	return find_node("GUID").my_guid


func hide_buttons():
	var buttons = get_parent().find_node("Buttons")
	var completed_label = get_parent().find_node("Completed")
	
	buttons.visible = not worked_today
	completed_label.visible = worked_today
	

func _on_day_started():
	worked_today = false
	hide_buttons()


func _on_Manager_pressed() -> void :
	DialogueManager._start_dialogue("intro_timeline")
	pass
