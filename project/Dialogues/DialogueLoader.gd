extends Node

signal deactivate
class_name DialogueLoader


export (String) var dialogue_path

func play_dialogue() -> void :
	emit_signal("deactivate")
	GameData.emit_signal("start_dialogue", dialogue_path)
	

static func load_dialogue(path: String) -> Dictionary:
	var file = File.new()
	var err = file.open(path, File.READ)
	if err != OK:
		print("WARNING: could not open dialogue " + path + " (error " + str(err) + ")")
		return {}
	var dict = parse_json(file.get_as_text())
	file.close()
	if not (dict is Dictionary) or dict.empty():
		print("WARNING: dialogue " + path + " is empty or invalid")
		return {}
	return dict
