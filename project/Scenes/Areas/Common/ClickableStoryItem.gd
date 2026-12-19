extends TextureButton

class_name ClickableItem

export (StoryItem.ID) var item_id

func _ready():
	check_item()
	connect("pressed", self, "_on_pressed")
	GameData.connect("update_time", self, "check_item")


func check_item():
	var pl = GameData.get_entity("player")
	if pl == null:
		visible = false
		return
		
	visible = not pl.has_story_item(item_id)
	if not visible:
		queue_free()

func _on_pressed():
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	
	pl.add_story_item(item_id)
	check_item()
