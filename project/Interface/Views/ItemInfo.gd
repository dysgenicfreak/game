extends VBoxContainer








func _ready() -> void :
	pass


func render(id):
	var item_id = id
	if (id == null):
		item_id = - 1
	find_node("ItemName").text = load(GameData.shop_items[str(item_id)]).item_name
	find_node("HighlightedItem").set_icon(item_id)
