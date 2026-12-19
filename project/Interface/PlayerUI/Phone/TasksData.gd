extends PanelContainer

export (PackedScene) var task_info_instance

func render(id: String, icon = null, progress = 0):
	var en = GameData.get_entity(id)
	if en == null:
		return
	
	
	
	$VBoxContainer / CharacterInfo / VBoxContainer / CharProgress.text = progress
	$VBoxContainer / CharacterInfo / CharIcon.texture = icon
	$VBoxContainer / CharacterInfo / VBoxContainer / CharName.text = id.capitalize()
	
	
	for child in $VBoxContainer / Tasks.get_children():
		child.queue_free()
	
	
	for task in en.character_tasks:
		var tii = task_info_instance.instance()
		$VBoxContainer / Tasks.add_child(tii)
		tii.render(task)
