extends Node

func _ready():
	set_action("idle")


func set_action(action: String):
	for child in get_children():
		child.visible = false
	
	var n = get_node_or_null(action)
	if n:
		n.visible = true
