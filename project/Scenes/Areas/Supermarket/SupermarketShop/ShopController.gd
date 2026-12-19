extends PanelContainer

signal items_changed(cart_items, total)

export (NodePath) var cart_path
var cart_items = []
var total: = 0



func _ready():
	var cart = get_node(cart_path)
	connect("items_changed", cart, "update_items")
	emit_signal("items_changed", cart_items, total)


func add_item(id: int):
	var d = {
		"id": id, 
		"ammount": 1, 
	}
	
	var found = false
	for item in cart_items:
		if item["id"] == id:
			item["ammount"] += 1
			found = true
			break
	if not found:
		cart_items.append(d)

	
	calculate_total()
	emit_signal("items_changed", cart_items, total)
	print("The total after sending is " + str(total))


func remove_item(id: int):
	for item in cart_items:
		if item["id"] == id:
			if item["ammount"] > 1:
				item["ammount"] -= 1
				break
			else:
				
				cart_items.erase(item)
				break
	
	calculate_total()
	emit_signal("items_changed", cart_items, total)
	

func calculate_total():
	total = 0
	for item in cart_items:
		var data = InventoryItem.get_item_data(item["id"]) as InventoryItem
		var item_total = data.item_price * item["ammount"]
		total += item_total


func checkout():
	if cart_items.size() < 1:
		return
	
	if Player.money >= total:
		
		var pl = GameData.get_entity("player")
		if pl == null:
			return
		
		
		for item in cart_items:
			pl.add_inventory_item(item["id"], item["ammount"])
		Player.money -= total
		cart_items = []
		total = 0
		emit_signal("items_changed", cart_items, total)
		GameData.emit_signal("update_counters")
	else:
		print("Not Enough Money to buy cart items!")
	pass
