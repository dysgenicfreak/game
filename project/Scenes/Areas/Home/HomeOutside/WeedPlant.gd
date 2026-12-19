extends Node2D








func _ready():
	GameData.connect("update_time", self, "check")
	check()
	
func check():
	var w = GameData.get_entity("weed_plant") as EntityMachine
	if w == null:
		visible = false
	
	$WeedPlantButton.visible = w.is_outside and not w.is_grown()
	$WeedPlantGrownButton.visible = w.is_outside and w.is_grown()
	
	if $WeedPlantGrownButton.visible == true:
		var amb = GameData.get_entity("amber")
		amb.discover_weed()
		


func _on_WeedPlantButton_mouse_entered():
	
	$Progress.render()


func _on_WeedPlantButton_mouse_exited():
	$Progress.visible = false


func _on_WeedPlantGrownButton_pressed():
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.add_story_item(StoryItem.ID.CANNABIS_SATIVA)
