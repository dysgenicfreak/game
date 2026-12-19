extends Node2D

func _ready() -> void :
	visible = false


func announce(day: int) -> void :
	visible = true
	$PanelContainer / AnimationPlayer.stop()
	$PanelContainer / AnimationPlayer.play("fadein")
	var text = "[center][wave amp=50 freq=2]DAY_HOLDER[/wave][/center]".replace("DAY_HOLDER", "Day " + str(day))
	$PanelContainer / DayText.bbcode_text = text



func _on_AnimationPlayer_animation_finished(anim_name: String) -> void :
	Player.next_day()
	get_tree().paused = false
