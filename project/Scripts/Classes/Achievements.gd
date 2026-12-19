extends Resource

class_name Achievements

enum IDS{
	SLEEP_NAKED = 0, 
	FIRST_HOTEL_SEX = 1, 
	FLASH_20_SUPERMARKET = 2, 
	SUPERMARKET_SERVE_10_CORRECT = 3, 
	USE_CHEAT_CODE = 4, 
	DRUNK_SEX = 5, 
}

export (IDS) var achievement_id
export (bool) var secret
export (String) var achievement_title
export (String, MULTILINE) var achievement_description
export (Texture) var achievement_icon

static func get_achievements():
	var ach = {
		IDS.SLEEP_NAKED: "res://Resources/Achievements/00_sleep_naked.tres", 
		IDS.FIRST_HOTEL_SEX: "res://Resources/Achievements/01_SexAtTheHotel.tres", 
		IDS.FLASH_20_SUPERMARKET: "res://Resources/Achievements/02_Flash20l.tres", 
		IDS.SUPERMARKET_SERVE_10_CORRECT: "res://Resources/Achievements/03_SERVER_10_RIGHT_SUPERmARKET.tres", 
		IDS.USE_CHEAT_CODE: "res://Resources/Achievements/04_Cheater.tres", 
		IDS.DRUNK_SEX: "res://Resources/Achievements/05_Drunk_Sex.tres", 
	}
	return ach


static func get_achievement_data(id: int):
	if id in get_achievements().keys():
		return get_achievements()[id]
	else:
		return null
