extends TextureRect
onready var msg_bubble = $"Screen/MainScreen/VBoxContainer/CenterContainer/AppsContainer/MessagesApp/MessagesBubble"
onready var tsk_bubble = $"Screen/MainScreen/VBoxContainer/CenterContainer/AppsContainer/TasksApp/TasksBubble"
signal close_phone
signal notifications_updated

func _ready() -> void :
	yield(get_tree(), "idle_frame")
	var pl = GameData.get_entity("player")
	
	if pl != null:
		pl.connect("tasks_updated", self, "check_notifications")
		pl.connect("messages_updated", self, "check_notifications")
		check_notifications()
	

func check_notifications():
	var pl = GameData.get_entity("player")
	
	if pl != null:
		msg_bubble.set_nuumber(pl.get_new_messages())
		tsk_bubble.set_nuumber(pl.get_new_tasks())
		emit_signal("notifications_updated")

