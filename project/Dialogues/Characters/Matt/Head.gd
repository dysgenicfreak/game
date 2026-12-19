extends Node2D


func set_skin(skin: String):
	for child in get_children():
		child.visible = (child.name == skin)
