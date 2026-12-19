extends Node2D

class_name AreaManager

export (String) var area_code
export (String) var area_name
export (String) var default_area
export (String) var GUID
export (Dictionary) var locations = {}


func _ready() -> void :
	
	if not is_in_group("savable"):
		add_to_group("savable")

	
	if not is_in_group("area_manager"):
		add_to_group("area_manager")
	
	if GUID == "":
		
		printerr("An Entity with no GUID found - From Entity Machine.gd")
		breakpoint


func enter_area(area = null):
	
	for manager in get_tree().get_nodes_in_group("area_manager"):
		manager.visible = false
	visible = true
	if default_area != null:
		var new_area = default_area if area == null else area
		switch_location(new_area)
	else:
		printerr("Default area does not exist")


func purge_children():
	
	for child in get_children():
		child.queue_free()
	
func switch_location(new_location: String):
	
	purge_children()
	
	
	if new_location in locations.keys():
		var n_scene = (load(locations[new_location]) as PackedScene).instance()
		Player.my_area_scene = new_location
		n_scene.area = int(area_code)
		add_child(n_scene)
	else:
		printerr("ERR:Location not found" + new_location)
		printerr("Switching to the default scene")
		switch_location(default_area)


func switch_area(new_area: int):
	
	print("Going to " + str(new_area))
	Player.prev_area = Player.my_area
	Player.my_area = new_area
	if (Player.move_to_current_area()):
		purge_children()


func hide():
	visible = false


func save():
	var data = {}
	
	return data
	


func load(data: Dictionary):
	pass


func get_guid():
	return GUID
