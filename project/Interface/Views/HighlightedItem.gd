extends PanelContainer



func _ready() -> void :
	find_node("TextureRect").texture = null
	
	
func set_icon(id):
	if (id != - 1):
		find_node("TextureRect").texture = load(GameData.shop_items[str(id)]).icon
	else:
		find_node("TextureRect").texture = null




