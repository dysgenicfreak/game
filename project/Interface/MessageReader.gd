extends PanelContainer

onready var sender_name = find_node("SenderName")
onready var sender_icon = find_node("SenderIcon")
onready var message_title = find_node("MessageTItle")
onready var message_date = find_node("MessageDate")
onready var message_text = find_node("MessageContent")


func _ready() -> void :
	visible = false


func render(msg_id: String):
	var data = load(GameData.PHONE_MESSAGES[msg_id]) as PhoneMessage
	
	sender_icon.texture = data.sender_icon
	sender_name.text = data.sender_name
	message_title.text = data.message_title
	message_text.text = format_sentence(data.message_text)
	
	
	for msg in Player.messages:
		if msg["id"] == msg_id:
			message_date.text = msg["message_date"]


func format_sentence(sentence: String) -> String:
		var result = sentence
		
		result = result.replace("[PLAYER_NAME]", Player.character.name)
		
		return result


func _on_BackButton_pressed() -> void :
	visible = false
