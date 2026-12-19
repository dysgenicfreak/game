extends PanelContainer








func _ready() -> void :
	visible = false







func _on_Button_pressed() -> void :
	visible = false


func _on_RichTextLabel_meta_clicked(meta) -> void :
	OS.shell_open(meta)
