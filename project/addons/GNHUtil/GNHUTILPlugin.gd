tool
extends EditorPlugin

const MainPanel = preload("res://addons/GNHUtil/MainScreen/GNHMainScreen.tscn")

var main_panel_instance


func _enter_tree() -> void :
	main_panel_instance = MainPanel.instance()
	get_editor_interface().get_editor_viewport().add_child(main_panel_instance)
	make_visible(false)


func _exit_tree() -> void :
	if main_panel_instance:
		main_panel_instance.queue_free()



func make_visible(visible):
	if main_panel_instance:
		main_panel_instance.visible = visible


func has_main_screen() -> bool:
	return true


func get_plugin_name():
	return "GNHUtil"


func get_plugin_icon():
	return get_editor_interface().get_base_control().get_icon("Node", "EditorIcons")
