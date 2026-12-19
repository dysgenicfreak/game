extends GridContainer

signal item_clicked(value)






func _ready() -> void :
	
	update_inventory()
	GameData.connect("update_inventory", self, "update_inventory")


func update_inventory():
	fill(Player.inventory)


func fill(dict):
	clear()
	
	
	for i in range(dict.size()):
		get_child(i).fill(dict[i]["id"], dict[i]["count"])
		

func clear():
	for i in get_children():
		i.clear()
	
	
	



