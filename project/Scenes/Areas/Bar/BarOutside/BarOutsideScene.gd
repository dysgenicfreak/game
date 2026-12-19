extends "res://Scripts/Classes/LocationManager.gd"

const SIDE_HUSTLE_FROM_HOUR = 22
const SIDE_HUSTLE_TO_HOUR = 4
const SIDE_HUSTLE_CHANCE = 30

var street_work = null


func _ready():
	button_nodes = {
		"christy": "BarOutsideBG/BG/ButtonsContainers/ChristyButton", 
		"judith": "BarOutsideBG/BG/ButtonsContainers/JudithButton", 
	}
	show_entities()
	street_work = load("res://Scenes/Areas/Bar/BarOutside/StreetWork.gd").new()
	street_work.name = "StreetWork"
	add_child(street_work)
	GameData.connect("update_time", self, "_on_update_time_side_hustle")
	_maybe_roll_side_hustle()
	

func _on_BarDoor_pressed():
	request_scene_change("BarEntrance")


func _on_DetailedActionButton_pressed():
	request_area_change( - 1)


func _on_ChristyButton_pressed():
	var chr = GameData.get_entity("christy")
	
	if chr != null:
		chr.interaction()


func _on_AlleyButton_pressed():
	if street_work != null:
		street_work.start_flow()


func _on_LookIntoAlleyButton_pressed():
	var side_hustle = load("res://Scenes/Areas/Bar/BarOutside/SideHustleScene.tscn").instance()
	add_child(side_hustle)
	side_hustle.play()


func _on_update_time_side_hustle():
	_maybe_roll_side_hustle()


func _side_hustle_window_open() -> bool:
	if not (Player.time >= SIDE_HUSTLE_FROM_HOUR or Player.time <= SIDE_HUSTLE_TO_HOUR):
		return false
	var christy_button = get_node_or_null("BarOutsideBG/BG/ButtonsContainers/ChristyButton")
	if christy_button == null:
		return false
	return christy_button.visible


func _maybe_roll_side_hustle(force_roll = - 1):
	var button = get_node_or_null("BarOutsideBG/BG/ButtonsContainers/LookIntoAlleyButton")
	if button == null:
		return
	if not _side_hustle_window_open():
		button.visible = false
		return
	if button.visible:
		return
	var chr = GameData.get_entity("christy")
	if chr == null:
		return
	if Player.sandbox_mode:
		chr.side_hustle_day = Player.days
		button.visible = true
		return
	if chr.side_hustle_day == Player.days:
		return
	var roll = force_roll if force_roll >= 0 else randi() % 100
	if roll < SIDE_HUSTLE_CHANCE:
		chr.side_hustle_day = Player.days
		button.visible = true
