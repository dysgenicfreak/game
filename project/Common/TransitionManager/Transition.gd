extends ColorRect

func _enter_tree() -> void :
	play_out()
	

func play_in():
	$AnimationPlayer.play("in")
	

func play_out():
	$AnimationPlayer.play("out")


func transition_time():
	return $AnimationPlayer.current_animation_length
