extends Node2D

func set_skin(i: int):
	for child in get_children():
		child.visible = false
	

	get_child(min(i, get_child_count() - 1)).visible = true
