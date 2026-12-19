extends Node


func _ready():
	if not is_in_group("emotion_setter"):
		add_to_group("emotion_setter")


func hide_children():
	for child in get_children():
		child.visible = false


func set_skin(emotion: String) -> void :
	var node = find_node(emotion)
	
	if node != null:
		hide_children()
		node.visible = true
	else:
		var n = find_node("neutral")
		if n != null:
			set_skin("neutral")
