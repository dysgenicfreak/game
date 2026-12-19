tool
extends "res://addons/dialogic/Editor/Events/Parts/EventPart.gd"


var default_icon_color = Color("#65989898")


onready var positions_container = $HBox / PositionsContainer


func _ready():
	for p in positions_container.get_children():
		p.connect("pressed", self, "position_button_pressed", [p.name])


func load_data(data: Dictionary):
	
	.load_data(data)
	
	
	check_active_position()


func get_preview():
	return ""

func get_character_color():
	for ch in DialogicUtil.get_character_list():
		if ch["file"] == event_data["character"]:
			return ch["color"]
	return default_icon_color

func position_button_pressed(name):
	clear_all_positions()
	var selected_index = name.split("-")[1]
	var button = positions_container.get_node("position-" + selected_index)
	button.set("self_modulate", get_character_color())
	button.pressed = true
	
	event_data["position"][selected_index] = true
	
	data_changed()

func clear_all_positions():
	for i in range(5):
		event_data["position"][str(i)] = false
	for p in positions_container.get_children():
		p.set("self_modulate", default_icon_color)
		p.pressed = false


func check_active_position(active_color = Color("#ffffff")):
	var index = 0
	for p in positions_container.get_children():
		if event_data["position"][str(index)]:
			p.pressed = true
			p.set("self_modulate", get_character_color())
		index += 1

