extends Node

export (String) var location_name
export (Array, String) var music_themes = ["day_theme", "night_theme"]
export (Array, String) var ambient_themes = ["", ""]
export (PackedScene) var location_dialogue_background

var area: int = 0
var button_nodes = {}


func _ready() -> void :
	
	GameData.save_game()
	
	if not is_in_group("location_manager"):
		add_to_group("location_manager")
	
	
	
	GameData.connect("update_time", self, "play_background_music")
	GameData.connect("update_time", self, "show_entities")
	play_background_music()

func get_manager():
	if get_parent() is AreaManager:
		return get_parent()
	else:
		return null
		

func request_scene_change(new_scene: String):
	if get_parent().has_method("switch_location"):
		get_parent().switch_location(new_scene)
	else:
		print_debug("Could not find the method swithc location on parent")

func request_area_change(new_area: int):
	if get_parent().has_method("switch_area"):
		get_parent().switch_area(new_area)
	else:
		print_debug("Could not find the method change area on parent")



func show_entities():
	"""
		Show the entities that are in teh current scene dependong no their characters
	"""
	for entity in button_nodes.keys():
		var ent = get_node(GameData.ENTITIES_PATHS[entity]) as EntityMachine
		if ent != null:
			var vis = (ent.current_scene == location_name) and (ent.current_area == area)
			var entity_node = get_node(button_nodes[entity])
			entity_node.visible = vis
			
			if vis:
				
				if entity_node.has_method("set_action"):
					entity_node.set_action(ent.current_action)
				
		else:
			printerr("Entity id was wrong " + entity)



func play_background_music():
	
	var day_music = Player.time > 4 and Player.time < 20
	var n = 0 if day_music else 1
	MusicManager.change_music(music_themes[n])


func get_location_dialogue_background():
	return location_dialogue_background
