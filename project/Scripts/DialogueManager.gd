extends Control


func _ready() -> void :
	
	pass


func _start_dialogue(dialogue: String, reset = false, custom_data = null, start_event = 0):
	GameData.save_game()
	
	
	DialogueUtil.set_dialgue_definitions()
	
	
	reset_characters_expressions()
	
	
	
	var d = Dialogic.start(dialogue, reset)
	if start_event > 0:
		d.dialog_node.start_source_event = start_event
	if custom_data != null:
		d.set_dialog_script(custom_data)
	add_child(d)
	
	d.connect("timeline_end", self, "_on_timeline_ended")
	
	
	var areas_node = get_node("/root/Game/Areas")
	if areas_node != null:
		areas_node.visible = false


func _on_timeline_ended(dialogue_name):
	
	var areas_node = get_node("/root/Game/Areas")
	if areas_node != null:
		areas_node.visible = true


func reset_characters_expressions():
	Dialogic.set_variable("player_expression", "")
	Dialogic.set_variable("matt_expression", "")
	Dialogic.set_variable("amber_expression", "")
	Dialogic.set_variable("judith_expression", "")
	Dialogic.set_variable("clark_expression", "")
	Dialogic.set_variable("christy_expression", "")
	Dialogic.set_variable("mandy_expression", "")


func end_dialogue():
	for child in get_children():
		child.queue_free()


func start_task_dialogue(task_id: int):
	var tast_data = Tasks.get_task_data(task_id)
	if task_id == null:
		return
	var dialogue_data = {
		"events":
			[
			{"background": "res://Dialogues/Backgrounds/UniversalBG.tscn", "event_id": "dialogic_021"}, 
			{"character": "character-1626128681.json", "event_id": "dialogic_001", "portrait": "", "text": "I can't do that right now"}
			]
		, "dialogic_version": "1.2.4", "project_name": "GoodNightHotel"
	}
	_start_dialogue("", false, dialogue_data)
