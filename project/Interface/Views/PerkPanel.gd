extends PanelContainer

var my_perk_id

func render(perk_id):
	my_perk_id = perk_id
	var data = Player.perks_data[str(perk_id)]
	
	$Label.text = data["name"]
	
	self_modulate = Color(data["color"])


func _on_PerkPanel_mouse_entered() -> void :
	get_tree().current_scene.find_node("PerkInfo").render(my_perk_id)
