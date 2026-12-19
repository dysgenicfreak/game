extends AreaManager

export (float) var open_time: = 10.0
export (float) var close_time: = 2.0



func is_open():
	var open = (Player.time >= open_time) and (Player.time <= close_time)
	return open
