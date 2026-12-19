extends Label








func _ready() -> void :
	var build_type = "patreon edition" if GameData.patreon_build else "public build"
	text = GameData.game_version + " - " + build_type
