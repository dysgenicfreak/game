tool
extends "res://addons/dialogic/Editor/Events/Parts/EventPart.gd"




onready var character_portrait_picker = $HBox / CharacterAndPortraitPicker
onready var position_picker = $HBox / PositionPicker
onready var mirror_button = $HBox / MirrorButton


func _ready():
	
	mirror_button.connect("toggled", self, "_on_MirrorButton_toggled")
	character_portrait_picker.connect("data_changed", self, "_on_CharacterPortraitPicker_data_changed")
	position_picker.connect("data_changed", self, "_on_PositionPicker_data_changed")
	
	
	mirror_button.icon = get_icon("MirrorX", "EditorIcons")


func load_data(data: Dictionary):
	
	.load_data(data)
	
	
	character_portrait_picker.load_data(data)
	position_picker.load_data(data)
	mirror_button.pressed = data["mirror"]


func get_preview():
	return ""

func _on_MirrorButton_toggled(toggle):
	event_data["mirror"] = toggle
	
	character_portrait_picker.load_data(event_data)
	position_picker.load_data(event_data)

	
	data_changed()

func _on_PositionPicker_data_changed(data):
	event_data = data
	
	character_portrait_picker.load_data(event_data)

	
	data_changed()

func _on_CharacterPortraitPicker_data_changed(data):
	event_data = data

	
	data_changed()
