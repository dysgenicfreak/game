extends Resource

class_name Tasks

enum IDS{
	SUPERMARKET_SHIFT = 0, 
	CHECKING_GNH = 1, 
	HOTEL_REGISTER = 2, 
	LILLY_MEETING = 3, 
	NAKED_PICTURE = 4, 
	USE_DILDO = 5, 
}

export (IDS) var task_id
export (String) var task_title
export (String) var task_instructinos
export (String, MULTILINE) var task_dialogue
export (int) var task_location
export (bool) var task_urgent = false
export (Texture) var task_icon


static func get_task_data(task_id: int):
	var tasks_data = {
		IDS.SUPERMARKET_SHIFT: "res://Resources/Tasks/00_supermarket_shift.tres", 
		IDS.CHECKING_GNH: "res://Resources/Tasks/01_CheckouTheHotel.tres", 
		IDS.HOTEL_REGISTER: "res://Resources/Tasks/02_hotel_regester.tres", 
		IDS.LILLY_MEETING: "res://Resources/Tasks/03_lilly_meeting.tres", 
		IDS.NAKED_PICTURE: "res://Resources/Tasks/04_naked_picture.tres", 
		IDS.USE_DILDO: "res://Resources/Tasks/05_use_dildo.tres", 
	}
	if task_id in tasks_data.keys():
		return tasks_data[task_id]
	else:
		return null
	

static func get_tasks_icon():
	return load("res://Interface/PlayerUI/Phone/GFX/Tasks.png") as Texture


static func get_messages_icon():
	return load("res://Interface/PlayerUI/Phone/GFX/Messages.png") as Texture

static func get_info_icon():
	return load("res://Interface/PlayerUI/info_icon.png") as Texture

