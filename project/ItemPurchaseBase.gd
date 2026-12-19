extends HBoxContainer

export (PackedScene) var vfx_instance
export (int) var item_id
var price = 0
var buy_qty = 1


func _ready() -> void :
	var item_data = load(GameData.shop_items[str(item_id)]) as ShopItem
	
	$ItemSlot.set_item_id(item_id)
	
	
	find_node("ItemName").text = item_data.item_name
	
	
	price = item_data.price
	find_node("PriceLabel").text = str(price) + "$"
	
	
	update_qty()
	
	
	
	for data in get_effects_data(item_data):
		add_vfx(data[0], data[1], data[2])


func get_effects_data(item_data: ShopItem):
	var data = []
	if item_data.energy_change != 0:
		var d = []
		var t = str(item_data.energy_change)
		d.append(t)
		d.append(load(GameData.energy_icon))
		d.append(VFXCounter.COUNTER_TYPE.ENERGY)
		data.append(d)
		
	if item_data.health_change != 0:
		var d = []
		var t = str(item_data.health_change)
		d.append(t)
		d.append(load(GameData.hp_icon))
		d.append(VFXCounter.COUNTER_TYPE.HP)
		data.append(d)
	
	if item_data.fitness_change != 0:
		var d = []
		var t = str(item_data.fitness_change)
		d.append(t)
		d.append(load(GameData.fitness_icon))
		d.append(VFXCounter.COUNTER_TYPE.STAMINA)
		data.append(d)
	
	if item_data.happiness_change != 0:
		var d = []
		var t = str(item_data.happiness_change)
		d.append(t)
		d.append(load(GameData.happiness_icon))
		d.append(VFXCounter.COUNTER_TYPE.HAPPINESS)
		data.append(d)
	
	if item_data.hunger_change != 0:
		var d = []
		var t = str(item_data.hunger_change)
		d.append(t)
		d.append(load(GameData.hunger_icon))
		d.append(VFXCounter.COUNTER_TYPE.HUNGER)
		data.append(d)

	return data


func add_vfx(text, icon, type):
	var cont = find_node("ItemEffects")
	var vfx = vfx_instance.instance()
	
	cont.add_child(vfx)
	vfx.render(text, icon)
	vfx.type = type
	vfx.is_static = true
	vfx.resize(0.5)

func reset():
	buy_qty = 1
	update_qty()


func update_qty():
	find_node("TotalPrice").text = str(buy_qty * price)
	find_node("QtyLabel").text = str(buy_qty).pad_zeros(2)


func _on_AddButton_pressed() -> void :
	buy_qty += 1
	buy_qty = clamp(buy_qty, 1, 99)
	update_qty()


func _on_DecButton_pressed() -> void :
	buy_qty -= 1
	buy_qty = clamp(buy_qty, 1, 99)
	update_qty()


func _on_BuyButton_pressed() -> void :
	
	var cost = buy_qty * price
	if (Player.money >= cost):
		var res = Player.add_inventory_item(item_id, buy_qty)
		if res:
			reset()
			Player.money -= cost
			
			GameData.emit_signal("update_inventory")
			GameData.emit_signal("update_counters")
		else:
			print_debug("You do not have space in your inventory")
	else:
		print_debug("You do not have enought money to buy this item")
	
	
