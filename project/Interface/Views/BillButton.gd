extends PanelContainer


var my_id = - 1
var price = - 1

func render(bill_id: int):
	for bill in Player.bills.my_bills:
		if bill["id"] == bill_id:
			my_id = bill_id
			$HBoxContainer / BillName.text = bill["name"]
			var delay = max(0, bill["init_day"] + bill["delay"] - Player.days)
			$HBoxContainer / BillDelay.text = str(delay) + " Days left."
			$HBoxContainer / BillPrice.text = str(bill["price"]) + "$"
			price = bill["price"]
			return



func _on_PayButton_pressed() -> void :
	
	if my_id == - 1:
		return
	
	
	if Player.money < price:
		OkayDialgue.render("Error", "You do not have enough money!")
		yield(OkayDialgue, "result_done")
		return
		
	
	Player.money -= price
	GameData.emit_signal("update_perks")
	
	MusicManager.play_sfx("coinpop")
	
	(Player.bills as GameData.Bills).remove_bill(my_id)
	
	
	if get_parent().has_method("render"):
		get_parent().has_method("render")
