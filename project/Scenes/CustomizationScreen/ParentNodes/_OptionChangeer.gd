extends HBoxContainer

signal index_changed(index)

onready var index = 0
export var max_range = 0

func set_max_range(mr: int):
	max_range = mr
	index = clamp(index, 0, max_range)

func inc_index():
	var temp = index + 1
	index = temp if temp < max_range else 0
	
	
	emit_signal("index_changed", index)


func dec_index():
	var temp = index - 1
	index = temp if temp >= 0 else max_range - 1
	
	
	emit_signal("index_changed", index)


func set_label(t: String):
	$Label.text = t


func _on_IncButton_pressed() -> void :
	inc_index()
	pass


func _on_DecButton_pressed() -> void :
	dec_index()
	pass
