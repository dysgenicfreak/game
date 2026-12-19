extends Node2D


func render(character: Customer):
	var c = character.get_skin_color()
	$Body.self_modulate = c
	$Body / Brows.self_modulate = c
	$Body / Eyewhie / Lines.self_modulate = c
	pass
