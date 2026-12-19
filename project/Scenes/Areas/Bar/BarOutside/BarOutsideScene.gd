extends "res://Scripts/Classes/LocationManager.gd"


func _ready():
	button_nodes = {
		"christy": "BarOutsideBG/BG/ButtonsContainers/ChristyButton", 
		"judith": "BarOutsideBG/BG/ButtonsContainers/JudithButton", 
	}
	show_entities()
	$BarOutsideBG/BG/ButtonsContainers/LookIntoAlley.visible = false
	if not GameData.is_connected("update_time", self, "_on_bar_outside_update_time"):
		GameData.connect("update_time", self, "_on_bar_outside_update_time")
	update_side_hustle()


func _exit_tree():
	var button = get_node_or_null("BarOutsideBG/BG/ButtonsContainers/LookIntoAlley")
	if button != null:
		button.visible = false


func _on_bar_outside_update_time():
	show_entities()
	update_side_hustle()


func player_at_bar_outside():
	var parent = get_parent()
	return Player.my_area_scene == "BarOutside" and parent != null and parent.visible


func christy_hotspot_visible():
	var hotspot = get_node_or_null("BarOutsideBG/BG/ButtonsContainers/ChristyButton")
	return hotspot != null and hotspot.visible


func side_hustle_hour_active():
	return Player.time >= 22.0 or Player.time <= 4.0


func update_side_hustle():
	var button = get_node_or_null("BarOutsideBG/BG/ButtonsContainers/LookIntoAlley")
	if button == null:
		return
	if not player_at_bar_outside() or not christy_hotspot_visible() or not side_hustle_hour_active():
		button.visible = false
		return
	var christy = GameData.get_entity("christy")
	if christy == null:
		button.visible = false
		return
	if not Player.sandbox_mode and christy.side_hustle_day == Player.days:
		return
	var street_work = get_node_or_null("StreetWork")
	if street_work == null:
		button.visible = false
		return
	var chance = 1.0 if Player.sandbox_mode else 0.3
	if street_work.roll(chance):
		christy.side_hustle_day = Player.days
		button.visible = true
		GameData.save_game()
	else:
		button.visible = false


func _on_BarDoor_pressed():
	request_scene_change("BarEntrance")


func _on_DetailedActionButton_pressed():
	request_area_change( - 1)


func _on_ChristyButton_pressed():
	var chr = GameData.get_entity("christy")
	
	if chr != null:
		chr.interaction()


func _on_Alley_pressed():
	$StreetWork.start()


func _on_LookIntoAlley_pressed():
	DialogueManager.prepare_for_jump()
	var side_scene = load("res://Scenes/Areas/Bar/BarOutside/SideHustleScene.tscn").instance()
	add_child(side_scene)
	side_scene.play()
