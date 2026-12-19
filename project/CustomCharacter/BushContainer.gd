extends Node2D


var pubs = []



func _ready() -> void :
	pubs.append($None)
	pubs.append($Bush1)
	pubs.append($Bush2)

func set_pub(i: int):
	for p in pubs:
		p.visible = false
		
	pubs[i].visible = true
