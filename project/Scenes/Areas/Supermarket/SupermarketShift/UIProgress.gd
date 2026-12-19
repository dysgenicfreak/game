extends TextureRect

onready var start_label = $StartLabel
onready var end_label = $EndLabel
onready var close_label = $CloseTime
onready var location = get_node("../..")

var colors = ["7bff60", "ff6060", "797979"]
func _ready() -> void :
	
	start_label.text = float_to_time(Player.time)
	end_label.text = float_to_time(Player.time + 8.0)
	close_label.visible = false
	check_availaible_slots()


func float_to_time(time: float) -> String:
	if time > 24:
		time -= 24
	var time_text: String
	var hour = int(time) % 12
	if hour == 0:
		hour = 12
	var pm = " PM" if ((time / 12) > 1.0) else " AM"
	var minutes = fmod(time, 1.0)
	var _fminutes = int(5 * int((minutes * 12)))
	_fminutes = str(_fminutes).pad_zeros(2)
	time_text = str(hour).pad_zeros(2) + ":" + _fminutes + pm

	return time_text



func check_availaible_slots():
	if location.get_manager() == null:
		return
	var current_time = Player.time
	for i in $Fills.get_child_count():
		var open = current_time + i < (location.get_manager().close_time)
		if not open:
			set_fill_color(i, 2)
			if close_label.visible == false:
				close_label.visible = true
				var c = $Fills.get_child(i)
				close_label.rect_global_position.x = c.global_position.x - 116 / 2


func set_fill_color(i: int, color):
	$Fills.get_child(i).modulate = Color(colors[color])

