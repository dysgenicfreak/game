extends "res://Scripts/Classes/LocationManager.gd"

func _ready() -> void :
	$TimelineMaker.visible = false
	
	
	if get_manager() != null:
		get_manager().connect("show_timeline", self, "_show_timeline")
		get_manager().connect("show_score", $HotelScore, "render_result")
		color_doors()
		GameData.connect("update_time", self, "color_doors")


func _on_Door101_pressed() -> void :
	server_client_at(101)


func _on_Door102_pressed() -> void :
	server_client_at(102)


func _on_Door103_pressed() -> void :
	server_client_at(103)


func _on_Door104_pressed() -> void :
	server_client_at(104)


func _on_Door105_pressed() -> void :
	server_client_at(105)


func _on_StairsButton_pressed() -> void :
	pass


func _on_ElevatorButton_pressed() -> void :
	request_scene_change("GNHElevator")


func server_client_at(room_number: int):
	var manager = get_manager()
	if manager != null:
		manager.serve_client_at(room_number)


func _show_timeline(max_poses):
	$TimelineMaker.visible = true
	$TimelineMaker.init(max_poses)



func _on_HotelScore_okay_pressed():
	
	pass


func color_doors():
	var mngr = GameData.get_area_manager("gnh")
	if mngr == null:
		return
	$Background / DoorsContainer / Door101.modulate = Color("deffb9") if not mngr.room_is_empty(101) else Color.white
	$Background / DoorsContainer / Door102.modulate = Color("deffb9") if not mngr.room_is_empty(102) else Color.white
	$Background / DoorsContainer / Door103.modulate = Color("deffb9") if not mngr.room_is_empty(103) else Color.white
	$Background / DoorsContainer / Door104.modulate = Color("deffb9") if not mngr.room_is_empty(104) else Color.white
	$Background / DoorsContainer / Door105.modulate = Color("deffb9") if not mngr.room_is_empty(105) else Color.white

		
