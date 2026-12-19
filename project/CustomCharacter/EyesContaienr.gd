extends Node2D

var eyes = []
var blinking = false
var eye_index = 0

func _ready() -> void :
	var t = randi() % 3
	$BlinkTimer.start(t)
	
	
	eyes.append($Eyes1)
	eyes.append($Eyes2)
	eyes.append($Eyes3)


func set_eye(i):
	eye_index = i
	for e in eyes:
		e.visible = false
	
	eyes[eye_index].visible = true


func _on_BlinkTimer_timeout() -> void :
	for part in get_tree().get_nodes_in_group("female_eye"):
		if is_a_parent_of(part):
			part.switch_blink()
	
	blinking = not blinking
	
	
	
	if blinking:
		var t = 0.1 if randi() % 2 == 0 else 0.2
		$BlinkTimer.start(t)
	else:
		var t = 0.3 + randi() % 4
		$BlinkTimer.start(t)




