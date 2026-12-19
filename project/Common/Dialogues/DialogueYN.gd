extends PanelContainer

signal ok_button_pressed
signal no_button_pressed


func _on_OkButton_pressed() -> void :
	emit_signal("ok_button_pressed")


func _on_NoButton_pressed() -> void :
	emit_signal("no_button_pressed")
