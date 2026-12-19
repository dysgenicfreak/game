extends Node2D

func _ready() -> void :
	GameData.connect("update_time", self, "on_off")
	on_off()
	
func on_off():
	var manager = GameData.get_area_manager("gym")
	if manager == null:
		return
	

	$On.visible = manager.is_open()
	$Off.visible = not manager.is_open()

