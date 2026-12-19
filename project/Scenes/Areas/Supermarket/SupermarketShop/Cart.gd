extends PanelContainer

export (PackedScene) var item_displayer
export (NodePath) var shop_manager_path

func update_items(cart_items, total):
	
	var container = $VBoxContainer / ScrollContainer / CartItems
	
	for child in container.get_children():
		child.queue_free()
	
	
	for item in cart_items:
		var i = item_displayer.instance()
		container.add_child(i)
		i.render(item["id"], item["ammount"])
		i.shop_manager = get_node(shop_manager_path)
		
	
	$VBoxContainer / TotalLabel / TotalPrice.text = str(total) + " $"
