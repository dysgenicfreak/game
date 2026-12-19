extends Node2D


func set_color(color_name: String):
	$Pupil.self_modulate = Color(color_name)
