extends Button

export (String) var url




func _on_donatebtn_pressed() -> void :
	OS.shell_open(url)
