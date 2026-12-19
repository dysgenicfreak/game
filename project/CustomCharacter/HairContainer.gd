extends Node2D

var hairs = []
var hair_index = 0

func _ready() -> void :
	hairs.append($Hair1)
	hairs.append($Hair2)
	hairs.append($Hair3)
	hairs.append($Hair4)
	hairs.append($Hair5)
	hairs.append($Hair6)
	hairs.append($Hair7)
	

	
func set_hair_type(b: int):
	hair_index = b
	for i in range(hairs.size()):
		hairs[i].visible = false
		
	hairs[b].visible = true
	
	












