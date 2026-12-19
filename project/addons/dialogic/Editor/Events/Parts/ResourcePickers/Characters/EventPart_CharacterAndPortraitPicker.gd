tool
extends "res://addons/dialogic/Editor/Events/Parts/EventPart.gd"


export (bool) var allow_portrait_dont_change: = true
export (bool) var allow_portrait_defintion: = true


onready var character_picker = $HBox / CharacterPicker
onready var portrait_picker = $HBox / PortraitPicker
onready var definition_picker = $HBox / DefinitionPicker


func _ready():
	character_picker.connect("data_changed", self, "_on_CharacterPicker_data_changed")
	portrait_picker.connect("data_changed", self, "_on_PortraitPicker_data_changed")
	portrait_picker.allow_dont_change = allow_portrait_dont_change
	portrait_picker.allow_definition = allow_portrait_defintion
	definition_picker.connect("data_changed", self, "_on_DefinitionPicker_data_changed")
	

func load_data(data: Dictionary):
	
	.load_data(data)
	
	
	portrait_picker.load_data(data)
	character_picker.load_data(data)
	portrait_picker.visible = get_character_data() and len(get_character_data()["portraits"]) > 1
	
	var has_port_defn = data["portrait"] == "[Definition]"
	if has_port_defn and data.has("port_defn"):
		definition_picker.load_data({"definition": data["port_defn"]})
	definition_picker.visible = has_port_defn


func get_preview():
	return ""


func get_character_data():
	for ch in DialogicUtil.get_character_list():
		if ch["file"] == event_data["character"]:
			return ch


func _on_CharacterPicker_data_changed(data):
	event_data = data
	
	
	portrait_picker.load_data(data)
	portrait_picker.visible = get_character_data() and len(get_character_data()["portraits"]) > 1
	
	
	data_changed()


func _on_PortraitPicker_data_changed(data):
	event_data = data
	
	
	character_picker.load_data(data)
	definition_picker.visible = event_data["portrait"] == "[Definition]"
	
	
	data_changed()


func _on_DefinitionPicker_data_changed(data):
	event_data["port_defn"] = data["definition"]

	
	data_changed()
