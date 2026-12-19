extends Node2D

export (float) var transition_time = 0.5
var transitions = []
var active_transition = 1
var new_scene = null

func _init() -> void :
	visible = true

func _ready() -> void :
	visible = true
	
	GameData.connect("transition_scene", self, "_on_scene_transition")
	transitions.append(find_node("Default"))
	transitions.append(find_node("Fade"))
	
	set_transition(active_transition)
	
	
	if GameData.trans_data is Dictionary:
		set_properties(GameData.trans_data)
		GameData.trans_data = null
	
	transition_out()


func set_transition(t: int):
	for tr in transitions:
		if not (tr is CanvasLayer):
			tr.visible = false
		else:
			tr.hide()
	
	if transitions[t] is CanvasLayer:
		transitions[t].hide(false)
	else:
		transitions[t].visible = true
		
	active_transition = t


func transition_in():
	active_transition().play_in()


func transition_out():
	active_transition().play_out()



func active_transition():
	return transitions[active_transition]


func _on_TransitionTime_timeout() -> void :
	get_tree().change_scene(new_scene)
	transition_out()
	

func _on_scene_transition(scene: String, transition_index = 0):
	

	set_transition(min(transition_index, transitions.size()))
	transition_in()
	var tt = active_transition().transition_time()
	find_node("TransitionTime").start(tt)
	new_scene = scene


func set_properties(trans_data):
	if trans_data is Dictionary:
		var trans_id = trans_data["id"]
		set_transition(trans_id)
		if "properties" in trans_data.keys():
			var properties = trans_data["properties"] as Dictionary
			for pro in properties.keys():
				transitions[trans_id].set(pro, properties[pro])
	
