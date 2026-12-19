extends PanelContainer

export (PackedScene) var message_button
onready var messages_list = find_node("MessagesList")



func _ready() -> void :
	GameData.connect("update_messages", self, "populate")
	populate()




















func populate():
	
	for child in messages_list.get_children():
		child.queue_free()
	
	
	var msgs = Player.messages.duplicate()
	msgs.invert()
	for msg in msgs:
		var msg_button = message_button.instance()
		msg_button.render(msg["id"], msg["data_path"])
		msg_button.set_date(msg["message_date"])
		messages_list.add_child(msg_button)
	





func _on_CloseButton_pressed() -> void :
	
	get_parent().show(false)
