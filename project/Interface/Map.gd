extends Node2D

signal map_changed

onready var map_button = get_tree().current_scene.find_node("MapButton")
onready var current_view = 0

func _ready() -> void :
	find_parent("Interface").connect("view_changed", self, "_on_view_changed")
	

















func _on_CityMap_map_updated() -> void :
	
	pass
	
func _on_MapButton_pressed() -> void :


	pass

func _on_view_changed(index):


	pass
