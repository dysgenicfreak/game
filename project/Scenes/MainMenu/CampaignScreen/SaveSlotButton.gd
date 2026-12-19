extends VBoxContainer

signal slot_button_pressed(index)

export var file_index: = 0
export (Resource) var character
onready var empty = true

func _ready():
	load_campaign_data()


func load_campaign_data():
	var code = GameData.load_game(file_index)
	
	if code is Dictionary:
		code = code["player"]
		empty = false
		character = GameData.decode_character(code["character"])
		var game_data = code
		$SaveSlot.render(game_data)
	else:
		empty = true
	
	
	$SaveSlot.set_empty(empty)


func _on_SaveSlotButton_pressed() -> void :
	emit_signal("slot_button_pressed", file_index)
	MusicManager.play_sfx("ui_hit")
	

func is_empty():
	return empty
