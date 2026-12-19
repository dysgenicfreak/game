extends HBoxContainer

signal color_changed(color, index)

var index = 0

func _ready() -> void :
	pass


func set_label(s):
	$Feature.text = s + " :"

func set_color(c):
	$ColorPicker.color = c


func _on_ColorPicker_color_changed(color: Color) -> void :
	emit_signal("color_changed", color, index)
