extends Label



func _process(delta: float) -> void :
	var new_pos = get_global_mouse_position() + Vector2.UP * 50
	set_global_position(new_pos)
