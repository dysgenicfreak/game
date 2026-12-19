tool
extends "res://addons/dialogic/Editor/Events/Parts/EventPart.gd"




onready var seconds_input = $HBox / SecondsBox


func _ready():
	seconds_input.connect("value_changed", self, "_on_SecondsInput_value_changed")
	pass


func load_data(data: Dictionary):
	
	.load_data(data)
	
	
	seconds_input.value = event_data["wait_seconds"]


func get_preview():
	return ""

func _on_SecondsInput_value_changed(value):
	event_data["wait_seconds"] = value
	
	
	data_changed()
