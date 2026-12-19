extends Node2D

export (Array, String) var face_expressions

export (String) var character_id
export (String) var character_definition
var is_speaking: = false


func _ready() -> void :
	
	GameData.connect("character_speaking", self, "on_character_speaking")
	
	
	
	var def_commands = Dialogic.get_variable(character_definition)
	
	print(def_commands)




func on_character_speaking(data):
	is_speaking = (data == character_id)
		


