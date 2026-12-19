extends Node2D


var brows = []
var brow_index = 0

func _ready() -> void :
	brows.append($Brow1)
	brows.append($Brow2)
	brows.append($Brow3)
	brows.append($Brow4)

	$AnimationPlayer.play("upndown")

func set_brow_type(b: int):
	for i in range(brows.size()):
		brows[i].visible = false
		
	brows[b].visible = true
	brow_index = b

func _on_BrowTimer_timeout() -> void :
	brows[brow_index].can_change_brows = true
	brows[brow_index].update_brows(brows[brow_index].my_state)
