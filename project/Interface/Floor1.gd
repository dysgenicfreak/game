extends Button

signal floor_selected(index)

export (int) var floor_id = 1


func _on_Floor1_pressed() -> void :
	emit_signal("floor_selected", floor_id)
