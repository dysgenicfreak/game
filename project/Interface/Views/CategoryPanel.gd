extends PanelContainer

var cats = []
var shops = []

func _ready() -> void :
	cats.append(find_node("FoodButton"))
	cats.append(find_node("OutfitsButton"))
	cats.append(find_node("MedcinesButton"))
	cats.append(find_node("PositionsButton"))
	
	
	shops.append(get_parent().find_node("FoodShop"))
	
	
	set_categorty(0)


func set_categorty(index: int):
	for b in cats:
		b.pressed = false
	
	for s in shops:
		s.visible = false
	
	cats[index].pressed = true
	shops[min(shops.size() - 1, index)].visible = true


func _on_FoodButton_pressed() -> void :
	set_categorty(0)


func _on_OutfitsButton_pressed() -> void :
	set_categorty(1)


func _on_PositionsButton_pressed() -> void :
	set_categorty(3)


func _on_MedcinesButton_pressed() -> void :
	set_categorty(2)
