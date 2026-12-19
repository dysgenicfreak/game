extends AnimatedSprite


func _ready():
	GameData.connect("update_time", self, "update_screen")
	update_screen()


func update_screen():
	playing = true
	
	var bar_manager = GameData.get_area_manager("bar")
	var tv_fixed = GameData.get_entity("lilly").tv_fixed
	
	if bar_manager.is_open():
		if tv_fixed:
			play("show1")
		else:
			play("static")
	else:
		play("off")
