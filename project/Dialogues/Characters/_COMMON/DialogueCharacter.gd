extends Node2D



export (String) var character_id
export (String) var character_definition
var is_speaking: = false


func _ready() -> void :
	
	GameData.connect("character_speaking", self, "fetch_command")
	fetch_command()





func on_character_speaking():
	
	pass

func fetch_command():
	var def_commands = Dialogic.get_variable(character_definition)
	var commands = def_commands.split(" ")
	print(def_commands)
	for command in commands:
		var params = command.split("=")
		if params.size() > 1:
			var cm = params[0]
			var pm = params[1]

			for part in get_tree().get_nodes_in_group(cm):
				if is_a_parent_of(part):
					part.set_skin(pm)
		else:
			pass
