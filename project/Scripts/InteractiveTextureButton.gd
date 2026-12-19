tool
extends TextureButton

export (String) var title = ""

class_name InteractiveButton

func _ready() -> void :
	connect("mouse_entered", self, "_on_mouse_entered")
	connect("mouse_exited", self, "_on_mouse_exited")
	connect("pressed", self, "_on_mouse_pressed")

func _on_mouse_entered() -> void :
	var string_label = get_tree().current_scene.find_node("InteractionName")
	if string_label:
		string_label.text = title
		string_label.visible = true


func _on_mouse_exited() -> void :
	var string_label = get_tree().current_scene.find_node("InteractionName")
	if string_label:
		string_label.text = title
		string_label.visible = false


func _on_mouse_pressed() -> void :
	var string_label = get_tree().current_scene.find_node("InteractionName")
	if string_label:
		string_label.visible = false

func _on_WorkButton_mouse_entered() -> void :
	pass
