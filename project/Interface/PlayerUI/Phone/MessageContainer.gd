extends PanelContainer

export (Texture) var default_speaker_icon

onready var msg_text = $HBoxContainer / VBoxContainer / MessageText
onready var speaker_icon = $HBoxContainer / SenderIcon
onready var speaker_name = $HBoxContainer / VBoxContainer / HBoxContainer / SernderName


func render_message(sender: String, msg: String, sender_icon: Texture = default_speaker_icon) -> void :
	msg_text.text = msg
	speaker_name.text = sender
	speaker_icon.texture = sender_icon
	pass
