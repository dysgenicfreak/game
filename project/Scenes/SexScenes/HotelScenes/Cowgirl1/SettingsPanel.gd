extends PanelContainer








func _ready() -> void :
	
	var player_entiry = GameData.get_entity("player")
	
	if player_entiry == null:
		return
	
	if not player_entiry.can_do_anal:
		lock_anal()
		


func lock_anal():
	$"VBoxContainer/Anal Options/AnalPoses".visible = false
	$"VBoxContainer/Anal Options/AnalWarning".visible = true
