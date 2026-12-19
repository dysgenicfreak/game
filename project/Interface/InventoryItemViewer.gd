extends PanelContainer

signal use_item(item_id)
var item_id: int = 0


func render(id: int, item_count: int):
	item_id = id
	
	var data = (InventoryItem.get_item_data(item_id)) as InventoryItem
	if data == null:
		return
	
	if item_count > 1:
		$HBoxContainer / TextureRect / ItemCount.text = str(item_count)
	else:
		$HBoxContainer / TextureRect / ItemCount.text = ""
	
	
	$HBoxContainer / TextureRect.texture = data.item_texture
	$HBoxContainer / Vbox / ItemName.text = data.item_name
	$HBoxContainer / Vbox / ItemDesc.bbcode_enabled = false
	$HBoxContainer / Vbox / ItemDesc.bbcode_enabled = true
	$HBoxContainer / Vbox / ItemDesc.bbcode_text = data.item_description
	


func _on_Use_pressed() -> void :
	emit_signal("use_item", item_id)
