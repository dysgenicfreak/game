extends Node2D

export (int) var my_area


func _ready():
	check()
	GameData.connect("update_time", self, "check")


func check():
	var cr = GameData.get_entity("christy")
	if cr == null:
		return
	
	visible = cr.current_deal == my_area


func _on_InteractiveButton_pressed():
	if not visible:
		return
	var cr = GameData.get_entity("christy")
	if cr == null:
		return
	
	cr.complete_deal()
	GameData.emit_signal("update_time")
