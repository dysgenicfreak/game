extends HBoxContainer

var shop_manager = null
var item_id = - 1

func _ready():
	$addButton.connect("pressed", self, "add_item")
	$RemoveButton.connect("pressed", self, "remove_item")


func render(id, ammount):
	item_id = id
	var data = InventoryItem.get_item_data(id) as InventoryItem
	
	$Name.text = "-" + data.item_name
	$Ammount.text = "X" + str(ammount).pad_zeros(2)


func add_item():
	shop_manager.add_item(item_id)


func remove_item():
	shop_manager.remove_item(item_id)
