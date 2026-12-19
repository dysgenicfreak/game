extends CenterContainer

func show_window(index: int):
	
	visible = true
	hide_all_children()
	
	get_child(index).visible = true


func hide_all_children():
	for child in get_children():
		child.visible = false


func hide():
	visible = false



func _gui_input(event: InputEvent) -> void :
	if event is InputEventMouseButton:
		if event.button_index == BUTTON_LEFT and event.pressed:
			hide()


func _on_PhoneUI_close_phone() -> void :
	hide()
