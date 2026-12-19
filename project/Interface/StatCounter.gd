extends PanelContainer

export (PackedScene) var bar_node
export (String) var stat_name
export (Color) var stat_color
export (Color) var inactive_color = Color("#454545")

onready var bar_container = $VBoxContainer / StatCounter / VBoxContainer / Counter / Bars
var max_bars: = 7

func _ready() -> void :
	set_value(10)


func set_value(val: int, maximum = 70):
	if bar_container.get_child_count() != maximum:
		for child in bar_container.get_children():
			child.queue_free()
		
		max_bars = maximum
		for i in range(max_bars / 10):
			var n = bar_node.instance()
			bar_container.add_child(n)
			n.self_modulate = stat_color if (i * 10 < val) else inactive_color
	else:
		for i in bar_container.get_child_count():
			bar_container.get_child(i).self_modulate = stat_color if (i * 10 < val) else inactive_color
	
	
	var t = stat_name + " [" + str(val) + "/" + str(maximum) + "]"
	$VBoxContainer / StatCounter / VBoxContainer / StatName.text = t
