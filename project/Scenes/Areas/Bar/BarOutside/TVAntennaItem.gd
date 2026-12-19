extends ClickableItem

func check_item():
	var pl = GameData.get_entity("player")
	if pl == null:
		visible = false
		return
		
	var li = GameData.get_entity("lilly")
	var tv_f = li.tv_fixed
	
	visible = ( not tv_f) and ( not pl.has_story_item(item_id))
