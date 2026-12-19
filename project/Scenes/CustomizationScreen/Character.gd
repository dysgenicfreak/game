extends Node2D

var back_view = false



func _ready() -> void :
	set_view(back_view)


func set_view(v: bool):
	back_view = v
	$BackView.visible = back_view
	$FrontView.visible = not back_view
	

func render(female_character):
	$BackView.render_character(female_character)
	$FrontView.render_character(female_character)


func _on_SwitchViewButton_pressed() -> void :
	set_view( not back_view)
