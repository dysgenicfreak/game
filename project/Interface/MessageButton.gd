extends PanelContainer

signal read_button_clicked

onready var message_reader = get_tree().current_scene.find_node("MessageReader")

var msg_id: String
var message_date: String


func _on_Button_pressed() -> void :
	emit_signal("read_button_clicked")
	for msg in Player.messages:
		var data_path = GameData.PHONE_MESSAGES[msg_id]
		if msg["data_path"] == data_path:
			msg["read"] = true
			GameData.emit_signal("update_messages")
			message_reader.visible = true
			message_reader.render(msg_id)

func render(_msg_id: String, message_data_path: String):
	self.msg_id = msg_id
	var data = load(message_data_path) as PhoneMessage
	
	
	$HBoxContainer / SenderIcon.texture = data.sender_icon
	$HBoxContainer / VBoxContainer / HBoxContainer / MessageTitle.text = data.message_title
	$HBoxContainer / VBoxContainer / MessagePhrase.text = "From : " + data.sender_name
	
	
	for msg in Player.messages:
		var data_path = GameData.PHONE_MESSAGES[_msg_id]
		if msg["data_path"] == data_path:
			$HBoxContainer / VBoxContainer / HBoxContainer / SeenLabel.visible = msg["read"]

func set_date(text: String):
	message_date = text
