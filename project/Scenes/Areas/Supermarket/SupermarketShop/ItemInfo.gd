extends PanelContainer


func render(id: int):
	var data = InventoryItem.get_item_data(id) as InventoryItem
	
	
	$VBoxContainer / ItemName.text = data.item_name
	
	$VBoxContainer / ItermDesc.bbcode_enabled = false
	$VBoxContainer / ItermDesc.bbcode_enabled = true
	$VBoxContainer / ItermDesc.bbcode_text = data.item_description
	
	$VBoxContainer / ItemEffects.text = generate_item_desc(data)


func clear():
	$VBoxContainer / ItemName.text = ""
	$VBoxContainer / ItermDesc.bbcode_text = ""
	$VBoxContainer / ItemEffects.text = ""


func generate_item_desc(data) -> String:
	var d = data as InventoryItem
	
	return ""
