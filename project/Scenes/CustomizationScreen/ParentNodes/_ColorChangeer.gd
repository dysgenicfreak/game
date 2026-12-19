extends HBoxContainer

signal index_changed(index)

onready var index = 0
export var max_range = 0



func inc_index():
	var temp = index + 1
	index = temp if temp < max_range else 0
	
	
	emit_signal("index_changed", index)


func dec_index():
	var temp = index - 1
	index = temp if temp >= 0 else max_range - 1
	
	
	emit_signal("index_changed", index)


func set_color(c: String):
	$ColorPanel / Color.modulate = Color(c)


func _on_IncButton_pressed() -> void :
	inc_index()
	pass


func _on_DecButton_pressed() -> void :
	dec_index()
	pass
