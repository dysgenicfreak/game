extends VBoxContainer

export (String) var char_id


func _ready():
	
	
	var gallery = find_parent("GalleryScreen")
	if gallery == null:
		breakpoint
	get_child(0).connect("pressed", gallery, "character_selector_pressed", [char_id])
	
	if not (char_id in Player.char_names.keys()):
		breakpoint
		return
	
	
	get_parent().connect("visibility_changed", self, "update_name")
	update_name()


func update_name():
	$CharName.text = Player.char_names[char_id]["name"]
