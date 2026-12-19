extends Control

export (bool) var closed_sign

export (int) var initial_day = 0
export (float) var open_time
export (float) var close_time


func _process(delta: float) -> void :
	if Player.days < initial_day:
		visible = true if closed_sign else false
		return
	if ((Player.time >= open_time) and (Player.time <= close_time)):
		visible = false if closed_sign else true
	else:
		visible = true if closed_sign else false
