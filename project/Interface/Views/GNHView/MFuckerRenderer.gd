extends PanelContainer

func render(character: Customer):
	find_node("colors").self_modulate = Color(character.get_skin_color())
