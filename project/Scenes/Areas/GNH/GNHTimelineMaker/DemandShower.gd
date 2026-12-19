extends HBoxContainer


func render(name, on = - 1):
	
	$Name.text = name
	
	var tex = null
	if on == 1:
		tex = load("res://Interface/PlayerUI/Phone/GFX/tasks types/task_done.png")
	elif on == 0:
		tex = load("res://Interface/PlayerUI/Phone/GFX/tasks types/task_wrong.png")
	else:
		tex = load("res://Interface/PlayerUI/Phone/GFX/tasks types/task_not_done.png")
	
	$Tick.texture = tex
