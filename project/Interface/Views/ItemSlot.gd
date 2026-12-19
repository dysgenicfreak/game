extends Button
enum MODE{
	SHOP, 
	INV, 
}

export (MODE) var my_mode = MODE.INV
export (int) var item_id = -1
var count: = 0


func _ready() -> void :
	render()
	
	
func render():
	
	if item_id == - 1:
		find_node("CountLabel").text = " "
		find_node("itemicon").texture = null
	else:
		
		find_node("itemicon").texture = load(GameData.shop_items[str(item_id)]).icon
		
		
		if my_mode == MODE.INV and count > 1:
			find_node("CountLabel").text = str(count)
		else:
			find_node("CountLabel").text = " "


func _on_ItemSlot_pressed() -> void :
	if my_mode == MODE.INV:
	
		if get_parent().has_signal("item_clicked"):
			get_parent().emit_signal("item_clicked", item_id)
		

func clear():
	count = 0
	item_id = - 1
	render()
	

func fill(id, ct):
	item_id = id
	count = ct
	render()
	

func set_item_id(id):
	item_id = id
	render()


	
	
	
