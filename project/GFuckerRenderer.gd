extends PanelContainer

export (bool) var my_character = true


func render(character = null):
	if my_character:
		find_node("character").render_character(Player.character)
