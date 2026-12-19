extends Label

func _ready():
	GameData.connect("update_messages", self, "update")
	update()


func update():
	var unread_messages = 0
	for msg in Player.messages:
		if msg["read"] == false:
			unread_messages += 1
	
	text = str(min(9, unread_messages))
	
	get_parent().visible = unread_messages > 0
