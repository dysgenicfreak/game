extends Resource

class_name PhoneMessage

enum IDS{
	RENT_PAYMENT = 0, 
	LILLY_MEETING = 1, 
	GNH_ACCEPTANCE = 2, 
}
export (IDS) var message_id
export (String) var sender_name
export (Texture) var sender_icon
export (String) var message_title
export (String, MULTILINE) var message_text


static func get_message_data(task_id: int):
	var tasks_data = {
		IDS.RENT_PAYMENT: "res://Resources/Messages/RentMessage.tres", 
		IDS.LILLY_MEETING: "res://Resources/Messages/LillyMeeting.tres", 
		IDS.GNH_ACCEPTANCE: "res://Resources/Messages/JobAcceptance.tres", 
	}
	if task_id in tasks_data.keys():
		return tasks_data[task_id]
	else:
		return null
