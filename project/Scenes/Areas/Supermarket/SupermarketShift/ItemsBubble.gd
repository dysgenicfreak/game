extends Node2D


onready var icons_container = $PanelContainer / HBoxContainer


func reset():
	for child in icons_container.get_children():
		child.queue_free()


func fill_items(items):
	reset()
	for path in items:
		var icon = TextureRect.new()
		icon.texture = load(path)
		icons_container.add_child(icon)
	
	$AnimationPlayer.play("FadeIn")
