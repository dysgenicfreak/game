extends PanelContainer

export (String) var char_id

onready var lineedit = $HBoxContainer / VBoxContainer / LineEdit


func _ready():
	if not (char_id in Player.char_names.keys()):
		printerr("Wrong key")
		breakpoint
	$HBoxContainer / VBoxContainer / HBoxContainer / SaveButton.connect("pressed", self, "save")
	$HBoxContainer / VBoxContainer / HBoxContainer / Reset.connect("pressed", self, "reset")
	
	
	var def_name = Player.char_names[char_id]["name"]
	lineedit.text = def_name
	
	
func reset():
	var def_name = Player.char_names[char_id]["default"]
	lineedit.text = def_name
	Player.char_names[char_id]["name"] = def_name
	GameData.save_game()


func save():
	
	var text = lineedit.text as String
	if not text.empty():
		Player.char_names[char_id]["name"] = text
		GameData.save_game()
	else:
		reset()
	
		
	
