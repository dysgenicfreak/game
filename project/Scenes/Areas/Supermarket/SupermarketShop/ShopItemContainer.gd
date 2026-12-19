extends PanelContainer

export (NodePath) var item_info_path
export (NodePath) var shop_manager_path
export (InventoryItem.ID) var item_id

func _ready():
	render()
	$VBoxContainer / TextureButton.connect("mouse_entered", self, "_on_mouse_entered")
	$VBoxContainer / TextureButton.connect("mouse_exited", self, "_on_mouse_left")
	$VBoxContainer / TextureButton.connect("pressed", self, "_on_pressed")

func render():
	var data = InventoryItem.get_item_data(item_id) as InventoryItem
	
	
	$VBoxContainer / Label.text = str(data.item_price) + " $"
	
	
	$VBoxContainer / TextureButton.texture_normal = data.item_texture


func _on_pressed():
	get_node(shop_manager_path).add_item(item_id)


func _on_mouse_entered():
	var info = get_node(item_info_path)
	info.render(item_id)

func _on_mouse_left():
	var info = get_node(item_info_path)
	info.clear()
