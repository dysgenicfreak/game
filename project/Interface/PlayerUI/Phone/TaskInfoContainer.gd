extends PanelContainer



func render(task_data):
	
	var task_type_icon = null
	match task_data["type"]:
		"story":
			task_type_icon = load("res://Interface/PlayerUI/Phone/GFX/tasks types/story_type.png")
			pass
		
		"job":
			task_type_icon = load("res://Interface/PlayerUI/Phone/GFX/tasks types/job_type.png")
			pass
		
		"scene":
			task_type_icon = load("res://Interface/PlayerUI/Phone/GFX/tasks types/scene_type.png")
			pass
	$TaskInfoContainer / TaskTypeIcon.texture = task_type_icon
	
	
	
	var task_title = task_data["hint"] if (task_data["known"]) else "No hint"
	$TaskInfoContainer / VBoxContainer / TaskTitle.text = task_title
	
	
	
	$TaskInfoContainer / VBoxContainer / TaskType.text = task_data["type_hint"]
	
	
	var icon = null
	if task_data["done"]:
		icon = load("res://Interface/PlayerUI/Phone/GFX/tasks types/task_done.png")
	else:
		icon = load("res://Interface/PlayerUI/Phone/GFX/tasks types/task_not_done.png")
	$TaskInfoContainer / done.texture = icon
