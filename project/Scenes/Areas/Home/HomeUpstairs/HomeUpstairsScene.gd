extends "res://Scripts/Classes/LocationManager.gd"

func _ready():
	
	var am = GameData.get_entity("amber") as EntityMachine
	if am != null:
		if am.current_scene == "HomeBathroom":
			
			var normal_text = load("res://Scenes/Areas/Home/HomeUpstairs/Gfx/BathroomDoorOpen.png")
			var hover_text = load("res://Scenes/Areas/Home/HomeUpstairs/Gfx/BathroomDoorOpenHover.png")
			$illuminator / BathroomDoorButton.texture_normal = normal_text
			$illuminator / BathroomDoorButton.texture_pressed = normal_text
			$illuminator / BathroomDoorButton.texture_hover = hover_text
			

func _on_Door1Button_pressed() -> void :
	request_scene_change("PlayersRoom")


func _on_Door2Button_pressed() -> void :
	
	
	var am = GameData.get_entity("amber")
	if am != null:
		if am.current_story_index > 0:
			DialogueManager._start_dialogue("amber_room")
			return
	DialogueManager._start_dialogue("SpareRoom")
	pass


func _on_BathroomDoorButton_pressed() -> void :
	
	var amb = GameData.get_entity("amber") as EntityMachine
	if amb != null:
		if amb.current_scene == "HomeBathroom":
			DialogueManager._start_dialogue("bathroom_amber_shower")
			return
	
	
	request_scene_change("HomeBathroom")


func _on_StairsButton_pressed() -> void :
	request_scene_change("HomeEntrance")
	pass
