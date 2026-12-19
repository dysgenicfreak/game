extends HBoxContainer

export (bool) var reversed = false

func _ready() -> void :
	set_count(1)

func set_count(i: int):
	var child_count = get_child_count()
	for c in range(child_count):
		var child_index = c
		if reversed:
			child_index = child_count - (c + 1)
		get_child(child_index).self_modulate.a = 1.0 if c < i else 0.4
