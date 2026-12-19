extends "res://Scripts/Classes/LocationManager.gd"

func _ready() -> void :
	$TimelineMaker.visible = false
	
	
	if get_manager() != null:
		get_manager().connect("show_timeline", self, "_show_timeline")
		get_manager().connect("show_score", $HotelScore, "render_result")
		color_doors()
		GameData.connect("update_time", self, "color_doors")


func _on_Door301_pressed() -> void :
	server_client_at(301)


func _on_Door302_pressed() -> void :
	server_client_at(302)


func _on_Door303_pressed() -> void :
	server_client_at(303)


func _on_Door304_pressed() -> void :
	server_client_at(304)


func _on_Door305_pressed() -> void :
	server_client_at(305)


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
	


func color_doors():
	var mngr = GameData.get_area_manager("gnh")
	if mngr == null:
		return
	$Background / DoorsContainer / Door301.modulate = Color("deffb9") if not mngr.room_is_empty(301) else Color.white
	$Background / DoorsContainer / Door302.modulate = Color("deffb9") if not mngr.room_is_empty(302) else Color.white
	$Background / DoorsContainer / Door303.modulate = Color("deffb9") if not mngr.room_is_empty(303) else Color.white
	$Background / DoorsContainer / Door304.modulate = Color("deffb9") if not mngr.room_is_empty(304) else Color.white
	$Background / DoorsContainer / Door305.modulate = Color("deffb9") if not mngr.room_is_empty(305) else Color.white
	pass
