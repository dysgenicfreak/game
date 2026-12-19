extends PanelContainer


func render(customer: Customer, room: int, demands: Array, promo = false):
	
	$HBoxContainer / CharacterInfo / Name.text = customer.customer_name
	$HBoxContainer / CharacterInfo / Room.text = "Room #" + str(room)
	$HBoxContainer / CharacterPortrait.render(customer)
	$HBoxContainer / CharacterInfo / SickChance / StdChance.text = "STD : " + str(customer.sick_chance) + "%"
	var col_range = [Color.lime, Color.yellow, Color.red]
	$HBoxContainer / CharacterInfo / SickChance / StdChance.modulate = col_range[floor(customer.sick_chance / 30)]
	
	var dem_text = ""
	for dem in demands:
		dem_text += "- " + dem + "\n"
	$HBoxContainer / CharacterInfo / DemandsText.text = dem_text
	
	
	
	if promo:
		$HBoxContainer / CharacterInfo / Promotion.visible = true
