extends Node2D



func _ready():
	
	var cr = GameData.get_entity("christy")
	
	if cr.current_deal != null:
		visible = true
		
		for child in get_node("../Portals").get_children():
			if child.building_id == cr.current_deal:
				position = child.position
				break
	else:
		visible = false

