extends Node

class_name Inventory

signal inventory_updated

var items: = {}


func add_item(item_code: int, ammout: int = 1):
	if has_item(item_code):
		
		items[str(item_code)] += ammout
	else:
		items[str(item_code)] = ammout
	emit_signal("inventory_updated")

func has_item(item_code: int) -> bool:
	var inside = false
	if str(item_code) in items.keys():
		if items[str(item_code)] > 0:
			return true
	return inside


func remove_item(item_code: int):
	items.erase(str(item_code))


func clear_empty():
	for key in items.keys():
		if items[key] <= 0:
			items.erase(key)
	
	
func clear():
	pass


func _to_string() -> String:
	return "Inventory"
	

func use_item(item_id):
	
	if not (has_item(item_id)):
		return false
	items[str(item_id)] -= 1
	clear_empty()
	emit_signal("inventory_updated")
	return true

func export_data():
	var data = {}
	data["items"] = items
	return data


func build_data(data):
	items = GameData.read_dict(data, "items", {})
	clear_empty()
