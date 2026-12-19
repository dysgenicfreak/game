extends Resource

class_name ShopItem



enum ID{
	NULL = - 1, 
	APPLE, 
	
}

export (ID) var item_id
export (String) var item_name
export (int) var price

export (Texture) var icon
export (int) var happiness_change
export (int) var energy_change
export (int) var fitness_change
export (int) var hunger_change
export (int) var health_change



static func get_item_data(id: int):
	var data = {
		
	}
	
	if id == ID.NULL:
		return null
	else:
		return load(data[id])
