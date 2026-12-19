extends PanelContainer


func render():
	visible = true
	var plant = GameData.get_entity("weed_plant")
	if plant == null:
		return
	
	var water = plant.current_water
	for i in range($HBox.get_child_count()):
		$HBox.get_child(i).modulate.a = 1 if i < water else 0.5
