extends AreaManager

export (float) var open_time: = 7.0
export (float) var close_time: = 22.0







func is_open() -> bool:
	return ((Player.time >= open_time) and Player.time <= close_time)
