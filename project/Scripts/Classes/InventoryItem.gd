extends Resource

class_name InventoryItem


enum ID{
	NULL = - 1, 
	ENERGY_DRINK = 100, 
	APPLE = 101, 
	RAW_CHICKEN = 102, 
	ICECREAM = 103, 
	BEER = 104, 
	PEPPER_SPRAY = 105, 
	STD_MEDS = 106, 
}

export (ID) var item_id
export (String) var item_name
export (Texture) var item_texture
export (int) var item_price
export (String, MULTILINE) var item_description
export (int) var hp_restored = 0
export (int) var happiness_restored = 0
export (int) var energy_restored = 0
export (int) var fitness_restored = 0


static func get_item_data(id: int):
	var data = {
		ID.NULL: "", 
		ID.ENERGY_DRINK: "res://Resources/Items/Inventory_items/energy_drink.tres", 
		ID.APPLE: "res://Resources/Items/Inventory_items/apple.tres", 
		ID.RAW_CHICKEN: "res://Resources/Items/Inventory_items/raw_chicken.tres", 
		ID.ICECREAM: "res://Resources/Items/Inventory_items/ice_cream.tres", 
		ID.BEER: "res://Resources/Items/Inventory_items/beer.tres", 
		ID.PEPPER_SPRAY: "res://Resources/Items/Inventory_items/pepper_spray.tres", 
		ID.STD_MEDS: "res://Resources/Items/Inventory_items/std_meds.tres", 
	}
	
	if id == ID.NULL:
		return null
	else:
		return load(data[id])
