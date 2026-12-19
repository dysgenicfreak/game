extends Node2D



var mouths = []



func _ready() -> void :
	mouths.append($Mouth1)
	mouths.append($Mouth2)
	mouths.append($Mouth3)



func set_mouth_style(i: int):
	for m in mouths:
		m.visible = false
		
	mouths[i].visible = true
