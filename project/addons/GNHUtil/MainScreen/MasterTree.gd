tool
extends Tree


var characters_tree
var actions_tree
var timelines_tree


func _ready() -> void :
	allow_rmb_select = true
	
	
	var root = self.create_item()
	self.set_hide_root(true)
	
	
	for menu in [
		"Characters", "Actions", "Timelines", 
	]:
		var sub_tree = create_item(root)
		sub_tree.set_text(0, menu)
		
		match menu:
			"Characters":
				characters_tree = sub_tree
			"Actions":
				actions_tree = sub_tree
			"Timelines":
				timelines_tree = sub_tree
	
	
	
	
