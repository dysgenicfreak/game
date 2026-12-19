extends CanvasModulate

func _ready() -> void :
	
	GameData.connect("update_time", self, "animate_day")
	$AnimationPlayer.stop()
	yield(get_tree(), "idle_frame")
	animate_day()


func animate_day():
	
	$AnimationPlayer.seek(Player.time, true)
