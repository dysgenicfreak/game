extends Node2D

func _ready() -> void :
	GameData.connect("update_time", self, "on_off")
	on_off()
	
func on_off():
	var manager = GameData.get_area_manager("photo_studio")
	if manager == null:
		return
	
	if manager.is_open():
		$Off.visible = false
		$On.visible = false
		return
	var daylilght = (Player.time >= 6.0 and Player.time <= 19)
	$On.visible = daylilght
	$Off.visible = not daylilght

