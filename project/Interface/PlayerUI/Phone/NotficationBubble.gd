extends Node2D


var number: = 0

func _ready() -> void :
	set_nuumber(number)
	
	
func set_nuumber(num: int):
	number = num
	$Number.text = str(number)
	visible = number > 0
