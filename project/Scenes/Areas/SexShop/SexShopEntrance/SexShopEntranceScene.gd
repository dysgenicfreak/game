extends "res://Scripts/Classes/LocationManager.gd"

func _ready() -> void :
	button_nodes = {
		"mandy": "illuminator/MandyButton"
	}
	show_entities()
	
	
	
	var manager = get_manager()
	if manager == null:
		return
	if not manager.is_open():
		get_node("illuminator/Desk/BoomBox").get_node("AnimationPlayer").stop()
		DialogueManager._start_dialogue("sex_shop_closed")


func _on_DetailedActionButton_pressed() -> void :
	request_area_change( - 1)


func _on_Mandy_pressed() -> void :
	var ma = GameData.get_entity("mandy")
	
	if ma == null:
		return
	
	ma.interaction()


func _on_ShopButton_pressed():
	var man = get_manager()
	if man == null:
		return
	
	if man.is_open():
		request_scene_change("SexShopShop")
	else:
		DialogueManager._start_dialogue("sex_shop_closed")
