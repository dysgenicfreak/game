extends Node2D

var open = true


func _ready() -> void :
	update_eye()

func update_eye():
	$Closed.visible = not open
	$Opened.visible = open
	
func switch_blink():
	open = not open
	update_eye()
	
