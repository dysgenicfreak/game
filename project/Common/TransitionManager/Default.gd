extends CanvasLayer

func hide(hide = true):
	get_child(0).visible = not hide
	get_child(1).visible = not hide
	


func _enter_tree() -> void :
	play_out()
	

func play_in():
	$AnimationPlayer.play("in")
	

func play_out():
	$AnimationPlayer.play("out")


func transition_time():
	return $AnimationPlayer.current_animation_length
