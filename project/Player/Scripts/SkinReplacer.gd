extends Node2D

export (String) var part_to_hide
export (bool) var unrelated = false
export (Array, String) var parts

func activate():
	var p = find_parent(part_to_hide)
	if not unrelated:
		p.self_modulate.a = 0.0
	else:
		for part in parts:
			var p2 = p.find_node(part)
			if p.is_a_parent_of(p2):
				p2.self_modulate.a = 0.0
