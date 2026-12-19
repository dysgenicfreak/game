extends Node2D


export (float) var current_time = 8

func _process(delta: float) -> void :
	if not GameData.game_state == GameData.GAME_STATES.PLAYING:
		return
	
	current_time += delta / 15
	$ClockTime.progress = 100.0 * (current_time / 24.0)
	
	
