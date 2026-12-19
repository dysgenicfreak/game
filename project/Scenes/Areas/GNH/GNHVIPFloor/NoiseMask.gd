extends Sprite


func _ready():
	
	visible = false
	var aur = GameData.get_entity("aurora") as EntityMachine
	if aur == null:
		return
	
	
	if aur.current_scene == "301" and aur.current_action == "fucking":
		DialogueManager._start_dialogue("hearing_aurora_sex_1")
		visible = true
