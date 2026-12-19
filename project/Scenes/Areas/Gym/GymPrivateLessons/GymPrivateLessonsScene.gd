extends "res://Scripts/Classes/LocationManager.gd"

export (NodePath) var hp_progress_container
export (NodePath) var fit_progress_container

func _ready():
	GameData.emit_signal("show_ui", false)
	render()

func render():
	var hp_cont = get_node(hp_progress_container)
	var fit_cont = get_node(fit_progress_container)
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	
	for i in range(hp_cont.get_child_count()):
		var cond = (70 + 10 * (i + 1) <= pl.max_health)
		hp_cont.get_child(i).set_done(cond)
	
	for i in range(fit_cont.get_child_count()):
		var cond = (70 + 10 * (i + 1) <= pl.max_fitness)
		fit_cont.get_child(i).set_done(cond)



func _on_ExitButton_pressed():
	GameData.emit_signal("show_ui", true)
	request_scene_change("GymEntrance")


func _on_HpTrainingButton_pressed():
	if Player.energy >= 5:
		Player.energy -= 5
		
		var pl = GameData.get_entity("player")
		pl.private_train(false)
		render()
	else:
		DialogueManager._start_dialogue("no_energy")

func _on_FitnessTrainingButton_pressed():
	if Player.energy >= 5:
		Player.energy -= 5
		
		var pl = GameData.get_entity("player")
		pl.private_train(true)
		render()
	else:
		DialogueManager._start_dialogue("no_energy")


	
