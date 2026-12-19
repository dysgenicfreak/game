extends VBoxContainer

export (String) var id

onready var views = get_node("../..")


func _ready():
	get_parent().connect("visibility_changed", self, "check_progress")
	check_progress()
			
func check_progress():
	if id == "story_tasks":
		var p = GameData.get_entity("player")
		if p == null:
			set_progress(0)
			return
		var tasks_done: = 0.0
		for task in p.tasks:
			if task["completed"] == true:
				tasks_done += 1
		var total = Tasks.IDS.size() as float
		set_progress(tasks_done / total)
	else:
		var en = GameData.get_entity(id)
		if en == null:
			set_progress(0)
			return
		
		if not en.get("character_tasks") == null:
			var total = en.character_tasks.size() as float
			if total == 0:
				return
			var tasks_done: = 0.0
			for task in en.character_tasks:
				if task["done"]:
					tasks_done += 1
			set_progress(tasks_done / total)
		else:
			
			breakpoint


func set_progress(pro: float):
	$progress.text = str(ceil(pro * 100)) + " %"


func _on_TextureRect_pressed():
	if id == "story_tasks":
		views.set_view(1)
	else:
		views.set_view(2)
		views.get_node("TasksData").render(id, $TextureRect.texture_normal, $progress.text)
