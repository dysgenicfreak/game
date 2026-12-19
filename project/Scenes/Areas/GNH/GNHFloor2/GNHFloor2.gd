extends "res://Scripts/Classes/LocationManager.gd"

func _ready() -> void :
	$TimelineMaker.visible = false


	if get_manager() != null:
		get_manager().connect("show_timeline", self, "_show_timeline")
		get_manager().connect("show_score", $HotelScore, "render_result")
		color_doors()
		GameData.connect("update_time", self, "color_doors")


func _on_Door201_pressed() -> void :
	server_client_at(201)


func _on_Door202_pressed() -> void :
	server_client_at(202)


func _on_Door203_pressed() -> void :
	server_client_at(203)


func _on_Door204_pressed() -> void :
	server_client_at(204)


func _on_Door205_pressed() -> void :
	server_client_at(205)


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
	$Background / DoorsContainer / Door201.modulate = Color("deffb9") if not mngr.room_is_empty(201) else Color.white
	$Background / DoorsContainer / Door202.modulate = Color("deffb9") if not mngr.room_is_empty(202) else Color.white
	$Background / DoorsContainer / Door203.modulate = Color("deffb9") if not mngr.room_is_empty(203) else Color.white
	$Background / DoorsContainer / Door204.modulate = Color("deffb9") if not mngr.room_is_empty(204) else Color.white
	$Background / DoorsContainer / Door205.modulate = Color("deffb9") if not mngr.room_is_empty(205) else Color.white
