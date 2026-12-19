extends Button


func _ready():
	GameData.connect("update_time", self, "check_work")
	check_work()
	


func check_work():
	var li = GameData.get_entity("lilly")
	if li == null:
		return
	
	visible = li.need_help
