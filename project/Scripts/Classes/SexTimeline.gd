extends Node

class_name SexTimeline

var client: Customer
var current_index: = 0
var performances = []
var total_money: = 0


func reset(new_client = null):
	Player.sex_partner = new_client
	current_index = 0
	client = new_client


func get_current_action_data():
	return GameData.SexSkills.get_position_data(client.actions[current_index])


func get_current_action_scene():
	return get_current_action_data().scene_path


func next_index() -> bool:
	
	if client == null:
		return false
		
	if (current_index < client.actions.size() - 1):
		current_index += 1
		return true
	else:
		return false


func add_performance(performance: float):
	performances.append(performance)


func get_average_performance() -> float:
	if client == null:
		return 0.0
	
	var average: = 0.0
	for f in performances:
		average += f
	average /= float(performances.size())
	return average

func advance():
	var next = next_index()
	if next:
		
		var scene_path = get_current_action_scene()
		GameData.emit_signal("transition_scene", scene_path)
	else:
		
		print_debug("Sex timeline ended add rewards from teh sextimeline.gd")
	return next
