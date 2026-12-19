extends PanelContainer


onready var window_contaier = $VBoxContainer / Views


func _ready() -> void :
	show_window(0)


func show_window(index: int):
	for child in window_contaier.get_children():
		child.visible = false
	
	
	window_contaier.get_child(index).visible = true


func _on_ConsumableButton_pressed() -> void :
	show_window(0)


func _on_ItemsButton_pressed() -> void :
	show_window(1)
