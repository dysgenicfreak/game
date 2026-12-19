extends "res://Scripts/Classes/LocationManager.gd"


func _ready() -> void :
	button_nodes = {
	"amber": "illuminator/ButtonsContainer/AmberButton", 
	}
	
	
	GameData.connect("entity_updated", self, "show_entities")
	show_entities()
	
	
	
	var am = GameData.get_entity("amber")
	if am != null:
		am.first_weed_deal()


func _on_StairsButton_pressed() -> void :
	
	request_scene_change("Upstairs")


func _on_TvButton_pressed() -> void:
	if YNDialgoue.get_child(0).visible:
		return
	YNDialgoue.render("Watch TV", "Watch a comedy for one hour? Gain up to 5 happiness.")
	yield(YNDialgoue, "result_done")
	if YNDialgoue.confirmed:
		Player.happiness += 5
		Player.increace_time(1)
		GameData.emit_signal("update_counters")
		GameData.save_game()


func _on_TableButton_pressed() -> void:
	var budget = "Cash on hand: $%d\nMonthly rent: $%d" % [Player.money, Player.RENT_AMMOUNT]
	OkayDialgue.render("Household budget", budget)


func has_chicken() -> bool:
	for item in Player.inventory:
		if item["id"] == GameData.SHOP_CODES.FOOD_CHICKEN and item["count"] > 0:
			return true
	return false


func _on_KitchenButton_pressed() -> void:
	if YNDialgoue.get_child(0).visible:
		return
	if not has_chicken():
		OkayDialgue.render("Cook dinner", "You need chicken. The supermarket sells it.")
		return
	YNDialgoue.render("Cook dinner", "Use one chicken to cook a meal? It takes half an hour.")
	yield(YNDialgoue, "result_done")
	if YNDialgoue.confirmed and has_chicken():
		Player.use_item(GameData.SHOP_CODES.FOOD_CHICKEN)
		Player.increace_time(0.5)
		GameData.emit_signal("update_inventory")
		GameData.emit_signal("update_counters")
		GameData.save_game()


func _on_OutsideButton_pressed() -> void :
	request_scene_change("HomeOutside")
