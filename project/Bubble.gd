extends Sprite








func _ready() -> void :
	set_random_scale()
	var animator = find_node("AnimationPlayer")
	animator.play("float")
	
	
	var an_time = animator.current_animation_length
	randomize()
	var r_second = rand_range(0, an_time)
	animator.seek(r_second)
	
	
	var c_pbs = min(1, 1.0 / scale.x)
	animator.playback_speed = c_pbs


func set_random_scale():
	randomize()
	var r_scale = rand_range(0.6, 2.2)
	scale.y = r_scale
	scale.x = r_scale
	
