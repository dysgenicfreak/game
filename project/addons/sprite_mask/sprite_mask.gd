tool
extends EditorPlugin

func _enter_tree():
	
	
	add_custom_type("SpriteMask", "Node2D", preload("res://addons/sprite_mask/SpriteMask.gd"), preload("res://addons/sprite_mask/sm_icon.png"))

func _exit_tree():
	
	
	remove_custom_type("SpriteMask")
