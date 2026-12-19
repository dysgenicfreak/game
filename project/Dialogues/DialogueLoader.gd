extends Node

signal deactivate
class_name DialogueLoader


export (String) var dialogue_path

func play_dialogue() -> void :
	emit_signal("deactivate")
	GameData.emit_signal("start_dialogue", dialogue_path)
	

static func load_dialogue(path: String) -> Dictionary:
	var file = File.new()
	assert (file.file_exists(path))
	file.open(path, File.READ)
	var dict = parse_json(file.get_as_text())
	assert (dict.size() > 0)
	return dict
