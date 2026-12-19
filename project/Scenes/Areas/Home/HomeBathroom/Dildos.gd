extends Node2D

var dildo_index = - 1
var dildos = []

func _ready():
	check()


func check():
	var pl = GameData.get_entity("player")
	if pl == null:
		visible = false
		return
	
	dildos = []
	if pl.has_story_item(StoryItem.ID.DILDO_WHITE):
		dildo_index = 0
		dildos.append(0)
	
	if pl.has_story_item(StoryItem.ID.DILDO_BLACK):
		dildo_index = 0
		dildos.append(1)
	
	visible = dildo_index != - 1
	
	
	show_dildos()
	

func show_dildos():
	
	$ChangeButotn.visible = dildos.size() > 1
	
	for i in range($DildoGfx.get_child_count()):
		$DildoGfx.get_child(i).visible = (i == dildo_index)
	

func switch_dildo():
	if dildo_index < dildos.size() - 1:
		dildo_index += 1
	else:
		dildo_index = 0
	
	
	show_dildos()


func use_dildo():
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	
	if not pl.has_story_item(StoryItem.ID.LUBE):
		DialogueManager._start_dialogue("dildo_no_lube")
		return
	
	if pl.fitness_points < 60:
		DialogueManager._start_dialogue("dildo_no_fitness")
		return
	
	
	pl.add_effect(Effects.ID.ANAL_LOVER)
	
	pl.complete_task(Tasks.IDS.USE_DILDO)
	DialogueManager._start_dialogue("dildo_no_scene")
