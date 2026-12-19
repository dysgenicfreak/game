extends Node2D

signal entered_bag

func reset():
	for child in get_children():
		if child is Position2D:
			continue
		
		child.get_child(0).reset()
