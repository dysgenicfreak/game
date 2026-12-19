extends Resource

class_name StoryItem

enum ID{
	NULL = - 1, 
	WATERING_CAN = 1, 
	BROKEN_BAR_ANTENA = 2, 
	LUBE = 3, 
	DILDO_WHITE = 4, 
	DILDO_BLACK = 5, 
	CANNABIS_SATIVA = 6, 
	BAR_TV_ANTENNA = 7, 
	MAGAZINE_BOOB_JOB_1 = 8, 
	BAR_COASTER = 9, 
	MAGAZINE_ANAL_1 = 10, 
	SEX_CATALOGUE = 11, 
}

export (ID) var item_id
export (String) var item_name
export (Texture) var item_texture
export (String, MULTILINE) var item_description
export (int) var item_price


static func get_item_data(id: int):
	var data = {
		ID.NULL: "", 
		ID.WATERING_CAN: "res://Resources/Items/StoryItem/watering_can.tres", 
		ID.DILDO_BLACK: "res://Resources/Items/StoryItem/dildo_black.tres", 
		ID.DILDO_WHITE: "res://Resources/Items/StoryItem/dildo_white.tres", 
		ID.CANNABIS_SATIVA: "res://Resources/Items/StoryItem/cannabis_sativa.tres", 
		ID.LUBE: "res://Resources/Items/StoryItem/lube.tres", 
		ID.BAR_TV_ANTENNA: "res://Resources/Items/StoryItem/bar_tv_antenna.tres", 
		ID.MAGAZINE_BOOB_JOB_1: "res://Resources/Items/StoryItem/magazine_boob_job_1.tres", 
		ID.BAR_COASTER: "res://Resources/Items/StoryItem/bar_coaster.tres", 
		ID.MAGAZINE_ANAL_1: "res://Resources/Items/StoryItem/magazine_anal_1.tres", 
		ID.SEX_CATALOGUE: "res://Resources/Items/StoryItem/sex_catalogue.tres", 
	}
	
	if id == ID.NULL:
		return null
	else:
		return load(data[id])
