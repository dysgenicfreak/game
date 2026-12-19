extends Node2D


var acc = []


func _ready() -> void :
	acc.append($None)
	acc.append($Blush)
	acc.append($Spots)
	acc.append($BeautyMark1)
	acc.append($BeautyMark2)

func set_face_acc(i):
	for a in acc:
		a.visible = false
		
	acc[i].visible = true
