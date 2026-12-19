extends PanelContainer

export (PackedScene) var task_container



func _ready() -> void :
	
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.connect("tasks_updated", self, "populate")
	populate()


func populate():
	for cild in $VBoxContainer / ScrollContainer / ViewsContainer / story_tasks / todo.get_children():
		cild.queue_free()
	
	for cild in $VBoxContainer / ScrollContainer / ViewsContainer / story_tasks / completed.get_children():
		cild.queue_free()
	
	var player_entity = GameData.get_entity("player")
	if player_entity == null:
		return
	
	
	"""
	Get all the tasks 
	create 2 lists - completed and not completed
	render them basically
	"""
	var completed_tasks = []
	var incomplete_tasks = []
	
	
	for task in player_entity.tasks:
		if task["completed"]:
			completed_tasks.append(task)
		else:
			incomplete_tasks.append(task)
	
	
	for task in incomplete_tasks:
		var task_data = load(Tasks.get_task_data(task["id"])) as Tasks
		var task_instance = task_container.instance()
		$VBoxContainer / ScrollContainer / ViewsContainer / story_tasks / todo.add_child(task_instance)
		if task_data.task_urgent:
			task_instance.render(bold_text(task_data.task_instructinos))
		else:
			task_instance.render(task_data.task_instructinos)
	
	for task in completed_tasks:
		var task_data = load(Tasks.get_task_data(task["id"])) as Tasks
		var task_instance = task_container.instance()
		$VBoxContainer / ScrollContainer / ViewsContainer / story_tasks / completed.add_child(task_instance)
		task_instance.render(strike_text(task_data.task_instructinos))


func strike_text(text: String) -> String:
	return "[s]" + text + "[/s]"

func bold_text(text: String) -> String:
	return "[b][color=red]" + text + "[/color][/b]"
