extends Node2D

func _ready() -> void :
	GameData.connect("update_time", self, "on_off")
	on_off()
	
func on_off():
	var manager = GameData.get_area_manager("photo_studio")
	if manager == null:
		return
	

	var daylilght = manager.is_open()
	$On.visible = daylilght
	$Off.visible = not daylilght

