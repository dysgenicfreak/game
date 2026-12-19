extends "res://Scripts/Classes/LocationManager.gd"

signal find_path(index)


var goto_area: = 0
var intentional: = false
var ambushed = false
var last_pos: = Vector2.ZERO
onready var navigation = $Navigation

func _ready() -> void :
	goto_area = Player.prev_area
	show_selected()
	
	navigation.init()
	var my_data = GameData.get_object_data(get_guid())
	if my_data != null:
		if GameData.DEBUG_VERBOSE:
			print(my_data)
		self.load(my_data)



func save():
	var data = {}
	
	data["ambushed"] = ambushed
	data["intentional"] = intentional


func load(data: Dictionary):
	goto_area = GameData.read_dict(data, "goto_area", 0)
	ambushed = GameData.read_dict(data, "ambushed", false)
	intentional = GameData.read_dict(data, "intentional", false)


func get_guid():
	return "city1_manager"



func show_selected():
	for part in get_tree().get_nodes_in_group("city_area_button"):
		if is_a_parent_of(part):
			part.check_selected()


func change_area():
	if goto_area == - 1:
		return
	intentional = false
	GameData.save_game()
	request_area_change(goto_area)


func _on_CityMap_find_path(index) -> void :
	$Navigation.find_path(index)

