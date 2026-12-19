extends Node2D








func _ready() -> void :
	pass


func blink():
	$Opened.visible = false
	$Closed.visible = true
	
	var blink_time = rand_range(0.1, 0.3)
	yield(get_tree().create_timer(blink_time), "timeout")
	
	$Opened.visible = true
	$Closed.visible = false
