extends GridContainer

var next_month_index: = 0



func _ready() -> void :
	next_month_index = fill_calendar(4, 31)
	cross_days()


func clear():
	for c in get_children():
		c.clear()


func fill_calendar(start_index: int, max_days: int):
	clear()
	
	for i in range(get_child_count()):
		if i >= start_index:
			var day_slot = get_child(i)
			if day_slot.has_method("set_day"):
				
				var day_count = 1 + i - start_index
				if (day_count <= max_days):
					day_slot.set_day(day_count)
				else:
					return i % 7


func cross_days():
	for i in get_children():
		i.cross(Player.day_count)
