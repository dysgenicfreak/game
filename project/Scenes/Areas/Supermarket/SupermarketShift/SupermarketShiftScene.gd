extends "res://Scripts/Classes/LocationManager.gd"




"""
	A supermarket customer
	-Generate some items that he wants. 3 to 4 from 6 total items 
	-
	-
"""
class SupermarketCustomer:
	var wanted_items = []
	var lewd = false
	var lewd_tip = 5
	var payout = 22
	var flashed = false
	
	func generate():
		randomize()
		
		var total_items = 3 + randi() % 2
		while wanted_items.size() < total_items:
			var item_id = randi() % 6
			if not (item_id in wanted_items):
				wanted_items.append(item_id)
		
		self.lewd = (randi() % 7 == 0)
		self.lewd_tip = 5 + randi() % 3
	
	
	func compare_items(items_got: Array):
		var points: = 0.0
		
		for my_item_id in items_got:
			if my_item_id in wanted_items:
				points += 1
			else:
				points -= 1
		
		var success_rate: float = points / float(max(wanted_items.size(), items_got.size()))
		return max(0, self.payout * success_rate)





onready var items_container = $illuminator / MinigameStuff / ItemsContainer
onready var clients_label = $UIHolder / ClientsLabel
onready var fails_label = $UIHolder / Fails
onready var earnings_label = $UIHolder / Earnings
onready var flash_button = $FlashHoler / FlashButton
onready var bag_button_animator = $illuminator / MinigameStuff / BagButton / AnimationPlayer
onready var customer = $illuminator / MinigameStuff / SupermarketCustomer
var first_time = true

var clients: = []
var current_client: = 0
var bag_items: = []
var items_icons = {
	0: "res://Scenes/Areas/Supermarket/SupermarketShift/GFX/GroceriesIcons/icons/Apple.png", 
	1: "res://Scenes/Areas/Supermarket/SupermarketShift/GFX/GroceriesIcons/icons/Cheese.png", 
	2: "res://Scenes/Areas/Supermarket/SupermarketShift/GFX/GroceriesIcons/icons/Bread.png", 
	3: "res://Scenes/Areas/Supermarket/SupermarketShift/GFX/GroceriesIcons/icons/Milk.png", 
	4: "res://Scenes/Areas/Supermarket/SupermarketShift/GFX/GroceriesIcons/icons/Pepper.png", 
	5: "res://Scenes/Areas/Supermarket/SupermarketShift/GFX/GroceriesIcons/icons/Meat.png", 
}


var clients_served: = 0
var clients_served_correctly: = 0
var earnings: = 0
var fails: = 0
var clients_flashed: = 0
var flash_earnings: = 0

func _ready() -> void :
	
	GameData.emit_signal("show_ui", false)
	
	
	init_game()



func init_game():
	
	for i in range(8):
		var customer = SupermarketCustomer.new()
		customer.generate()
		clients.append(customer)
	
	reset_customer()


func next_client():
	
	if current_client >= clients.size():
		return
	
	$illuminator / MinigameStuff / CheckoutBUtton.disabled = true
	flash_button.disabled = true
	
	
	var earned = clients[current_client].compare_items(bag_items)
	earnings += earned
	clients_served += 1
	Player.energy -= 1
	if earned != clients[current_client].payout:
		fails += 1
		$UIHolder / UIProgress.set_fill_color(current_client, 1)
		customer.angry()
	else:
		customer.happy()
		$UIHolder / UIProgress.set_fill_color(current_client, 0)
		clients_served_correctly += 1
	
	customer.fade_out()
	update_ui()
	yield(get_tree().create_timer(1), "timeout")
	
	
	current_client += 1
	Player.increace_time(1)
	if current_client >= clients.size() or (Player.time >= get_manager().close_time):
		
		EndShift()
		return
	reset_customer()
	
	bag_items = []
	items_container.reset()
	
	
	flash_button.disabled = false
	$illuminator / MinigameStuff / CheckoutBUtton.disabled = false
	update_ui()


func update_ui():
	clients_label.text = "Clients : " + str(clients_served) + "/8"
	earnings_label.text = "Earnings : " + str(earnings) + "$"
	fails_label.text = "Fails : " + str(fails)


func reset_customer():
	var items = clients[current_client].wanted_items
	var paths = []
	for i in items:
		paths.append(items_icons[i])
	customer.reset(paths)
	customer.generate_character()
	
	if clients[current_client].lewd:
		customer.set_expression("lewd")


func _on_BagButton_pressed() -> void :
	
	if current_client > clients.size() - 1:
		
		return
	if bag_items.size() != 0:
		return
	
	for item_con in items_container.get_children():
		if (item_con is Position2D):
			continue
		var item = item_con.get_child(0)
		if item.active:
			
			bag_items.append(item.item_id)
			item.go_to_basket()
			
			yield(get_tree().create_timer(0.2), "timeout")
	
	print_debug("Bag items")
	print(bag_items)


func _on_CheckoutBUtton_pressed() -> void :
	
	if Player.energy < 1:
		EndShift()
		return
	next_client()


func _on_DetailedActionButton_pressed() -> void :
	
	EndShift()


func _on_FlashButton_pressed() -> void :
	if current_client > clients.size() - 1:
		
		return
	
	
	
	$illuminator / PlayerSupermarketShiftCharacter.flash_tits(true)
	clients_flashed += 1
	clients[current_client].flashed = true
	if clients[current_client].lewd:
		flash_button.disabled = true
		yield(get_tree().create_timer(0.2), "timeout")
		customer.happy()
		earnings += 5
		flash_earnings += 5
	else:
		yield(get_tree().create_timer(0.2), "timeout")
		
		customer.angry()
		fails += 1
		
		yield(get_tree().create_timer(0.5), "timeout")
		next_client()
		
		
	update_ui()


func EndShift():
	
	flash_button.disabled = true
	$illuminator / MinigameStuff / CheckoutBUtton.disabled = true
	$illuminator / MinigameStuff / BagButton.disabled = true
	first_time = false
	


	
	
	
	
	
	var pl = GameData.get_entity("player")
	if pl != null:
		pl.complete_task(Tasks.IDS.SUPERMARKET_SHIFT)
		Player.money += earnings * pl.performance_multiplier
		GameData.emit_signal("update_counters")
		GameData.emit_signal("show_ui", true)
	
	
	if GameData.get_entity_story_index("landlord") == 0:
		GameData.set_entity_story_index("landlord", 1)
		print_debug("Landlord Story index changed in the suprtmarket entrance")
	
	
	if clients_served > 0:
		get_manager().worked_today = true
		
		get_manager().total_served_clients += clients_served
		get_manager().total_flashes += clients_flashed
		get_manager().total_earnings += earnings
		get_manager().total_flash_earnings += flash_earnings
		get_manager().total_served_clients_correctly += clients_served_correctly
		get_manager().check_achievements()
		pl.work_hours += clients_served
		pl.check_effects()
		
	GameData.save_game()
	request_scene_change("SupermarketEntrance")


func _on_ItemsContainer_entered_bag() -> void :
	bag_button_animator.play("pulse")


func _on_NoteButton_pressed() -> void :
	$CanvasLayer / TutorialPanel.visible = true


func save():
	var data = .save()
	data["first_time"] = first_time
	return data


func load(data):
	first_time = GameData.read_dict(data, "first_time", false)
	
	if not first_time:
		$CanvasLayer / TutorialPanel.visible = true
	else:
		$CanvasLayer / TutorialPanel.visible = false
