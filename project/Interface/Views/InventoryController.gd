extends HBoxContainer

var current_item = null
export (PackedScene) var vfx_instance


func _ready() -> void :
	pass



func _on_ItemsGrid_item_clicked(value) -> void :
	find_node("ItemInfo").render(value)
	current_item = value
	
	var cont = find_node("SelectedItemEffects")
	
	for child in cont.get_children():
		child.queue_free()
		
	if current_item == - 1:
		return
	
		
	var item_data = load(GameData.shop_items[str(current_item)]) as ShopItem
	var item_effects = get_effects_data(item_data)
	
	for vfx in item_effects:
		add_vfx(vfx[0], vfx[1], vfx[2])
	

func _on_UseButton_pressed() -> void :
	
	if current_item == null:
		return
	
	var res = Player.use_item(current_item)
	
	find_node("ItemsGrid").update_inventory()
	
	
	var cont = find_node("SelectedItemEffects")
	
	for child in cont.get_children():
		
		var vfx = vfx_instance.instance()
		
		var data = child.export_data()
		get_tree().current_scene.add_child(vfx)
		vfx.render(data[0], data[1])
		vfx.type = data[2]
		vfx.set_global_pos(data[3])
		
		
		vfx.animate_vfx()
		yield(get_tree().create_timer(0.1), "timeout")
		
	
	if res:
		
		current_item = null
		find_node("ItemInfo").render(current_item)
		
		for child in cont.get_children():
			child.queue_free()
		pass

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
	var cont = find_node("SelectedItemEffects")
	var vfx = vfx_instance.instance()
	
	cont.add_child(vfx)
	vfx.render(text, icon)
	vfx.type = type
	vfx.is_static = true
