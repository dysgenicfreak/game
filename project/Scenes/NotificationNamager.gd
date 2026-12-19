extends CanvasLayer

class_name NotificationManager

enum NOTIFICATION_TYPE{
	LABEL, 
	OKAY, 
}

var ui_notifications = []
var is_running = false

var wait_time = 0.1

func get_guid():
	return "notification_manager"

func save():
	var data = {}
	data["ui_notifications"] = ui_notifications
	return data


func load(data):
	ui_notifications = GameData.read_dict(data, "ui_notifications", [])
	pass


func fetch_notifications():
	if is_running:
		return
	
	is_running = true
	while 1:
		var notif = ui_notifications.pop_front()
		if not notif:
			break
		var type = notif["type"]
		if type == "label":
			$LabelNotification / VBoxContainer / Label.text = notif["text"]
			if notif["icon"] != null:
				$LabelNotification / VBoxContainer / TextureRect.texture = notif["icon"]
			else:
				$LabelNotification / VBoxContainer / TextureRect.texture = Tasks.get_info_icon()
			$LabelNotification / AnimationPlayer.play("notificatino")
			yield($LabelNotification / AnimationPlayer, "animation_finished")
		elif type == "okay":
			$OkayNotification / AnimationPlayer.play("notificatino")
			$OkayNotification / VBoxContainer / Title.text = notif["title"]
			$OkayNotification / VBoxContainer / Label.text = notif["text"]
			if notif["icon"] != null:
				$OkayNotification / VBoxContainer / TextureRect.texture = notif["icon"]
			else:
				$LabelNotification / VBoxContainer / TextureRect.texture = Tasks.get_info_icon()
			$OkayNotification / VBoxContainer / OkayButton.text = notif["btn_text"]
			yield($OkayNotification, "okay_clicked")
		
		
		yield(get_tree().create_timer(wait_time), "timeout")
	is_running = false
	GameData.save_game()


func add_label_notification(text: String, icon = null):
	var not_data = {
		"type": "label", 
		"text": text, 
		"icon": icon, 
	}
	ui_notifications.append(not_data)
	fetch_notifications()


func add_okay_notification(title: String, text: String = "", icon = null, btn_text = "OKAY"):
	var not_data = {
		"type": "okay", 
		"title": title, 
		"text": text, 
		"icon": icon, 
		"btn_text": btn_text, 
	}
	ui_notifications.append(not_data)
	fetch_notifications()
