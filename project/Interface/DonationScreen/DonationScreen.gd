extends PanelContainer



func _on_BackButton_pressed() -> void :
	visible = false


func _on_RichTextLabel_meta_clicked(meta) -> void :
	OS.shell_open(meta)
