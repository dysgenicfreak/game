extends PanelContainer

var written: = false
var my_value: = 99

func _ready():
	$Cross.visible = false

func set_panel_color(c: String):
	self_modulate = Color(c)

func set_day(d: int):
	my_value = d
	$Label.text = str(d).pad_zeros(2)
	written = true



func clear():
	$Label.text = " "
	written = false

func cross(cur_day: int):
	if my_value < cur_day:
		
		set_panel_color("#e6e6e6")
		
		if written:
			$Cross.visible = true
