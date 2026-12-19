extends Button

export (String) var add




func _on_Button_pressed() -> void :
	OS.set_clipboard(add)
