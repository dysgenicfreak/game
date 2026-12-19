extends Particles2D

func start_cumming() -> void :
	if emitting:
		return
	emitting = true
	yield(get_tree().create_timer(0.5), "timeout")
	emitting = false
