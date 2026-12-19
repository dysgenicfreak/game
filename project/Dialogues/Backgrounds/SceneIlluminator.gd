extends Node2D

export (Gradient) var light_gradient


func _ready() -> void :
	
	
	GameData.connect("update_time", self, "illuminate")
	illuminate()
	
	
	



func illuminate():
	modulate = (light_gradient as Gradient).interpolate(Player.time / 24.0)


func _on_Switchers_mouse_entered():
	pass


func _on_Switchers_mouse_exited():
	pass
