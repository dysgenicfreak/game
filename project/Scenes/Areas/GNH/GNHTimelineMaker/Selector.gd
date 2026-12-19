extends GridContainer

export (PackedScene) var pos_selector

var target = null

func _ready() -> void :
	populate()
	

func populate():
	
	for child in get_children():
		child.queue_free()
	
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	var positions = pl.sex_positions
	if Player.sandbox_mode:
		positions = []
		for i in SexPosition.ID.values():
			if playable_hotel_scene(i):
				positions.append(i)
	for i in positions:
		var data = load(SexPosition.get_position_data(i)) as SexPosition
		
		var b = pos_selector.instance()
		add_child(b)
		
		
		b.set_id(data.position_id)
		b.connect("mouse_hovered", self, "show_pos_info")
		b.connect("data_returned", self, "on_data_returned")


func playable_hotel_scene(position_id: int) -> bool:
	var position_path = SexPosition.get_position_data(position_id)
	if position_path == null:
		return false
	var data = load(position_path) as SexPosition
	if data == null:
		return false
	var scene_id = data.scene_id
	if not scene_id in SexScene.ID.values():
		return false
	var path = SexScene.get_scene_path(scene_id)
	return not path.empty() and path.find("HotelScenes") >= 0 and ResourceLoader.exists(path)


func show_pos_info(name, tags):
	get_node("../PosName").text = name
	get_node("../Tags").text = arr_join(tags, ", ")


func arr_join(arr, separator = ""):
	var output = "";
	for s in arr:
		output += str(s) + separator
	output = output.left(output.length() - separator.length())
	return output


func on_data_returned(pos_id):
	if target != null:
		if target.has_method("set_id"):
			target.set_id(pos_id)
	
	close()


func close():
	get_node("../..").visible = false
