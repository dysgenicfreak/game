extends Node2D

const VIEW_WIDTH = 1920
const EXTRA_SPACE = 190
export (float) var influence = 0

onready var start_x = position.x


func _process(delta):
	var ammount: float = (VIEW_WIDTH / 2) - get_global_mouse_position().x
	var target_pos = start_x - (influence * (ammount * EXTRA_SPACE / VIEW_WIDTH / 2))
	var new_pos = Vector2(target_pos, position.y)
	
	position = position.linear_interpolate(new_pos, delta * 3)
