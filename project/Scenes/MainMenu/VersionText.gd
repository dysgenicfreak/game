extends Label




func _ready() -> void :
	var additional = "Patreon Edition" if GameData.patreon_build else "Public"
	text = GameData.game_version + " - " + additional

