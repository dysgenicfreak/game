extends Node

const RENT_AMMOUNT = 500
const GNH_PAYRATE = [20, 30, 40, 50, 60]
const MAX_ENERGY = 20

enum PERKS{
	HAPPY = 0, 
	HEALTHY = 1, 
	FIT = 2, 
	FULL = 3, 
	STD = 4, 
	DRUNK = 5, 
	STARVING = 6, 
	DEPRESSED = 7, 
	INFAMOUS = 8, 
	TIRED = 9, 
	LAZY = 10, 
	SLEEPY = 11, 
}

var perks_data = {
	"0": {
		"name": "Happy", 
		"condition": "", 
		"effect": "+0.5 performance multiplier", 
		"color": "#52c03b", 
	}, 
	"1": {
		"name": "Healthy", 
		"condition": "", 
		"effect": "+10 extra Energy evey day.", 
		"color": "#52c03b", 
	}, 
	"2": {
		"name": "Fit", 
		"condition": "", 
		"effect": "+0.2 payrate from Escorting", 
		"color": "#52c03b", 
	}, 
	"3": {
		"name": "Full", 
		"condition": "", 
		"effect": "+5 extra Energy everyday", 
		"color": "#52c03b", 
	}, 
	"4": {
		"name": "STD", 
		"condition": "", 
		"effect": "slow movement\n-0.2 performance multiplier", 
		"color": "#c03b3b", 
	}, 
	"5": {
		"name": "Drunk", 
		"condition": "you had too much alcohol", 
		"effect": "", 
		"color": "#c03b3b", 
	}, 
	"6": {
		"name": "Starving", 
		"condition": "Your hunger points are too low", 
		"effect": "-10 Health everyday", 
		"color": "#c03b3b", 
	}, 
	"7": {
		"name": "Depressed", 
		"condition": "Your happiness points are too loww", 
		"effect": "-0.5 performance multiplier", 
		"color": "#c03b3b", 
	}, 
	"8": {
		"name": "Infamous", 
		"condition": "", 
		"effect": "-0.2 payrate from all sources", 
		"color": "#c03b3b", 
	}, 
	"9": {
		"name": "Tired", 
		"condition": "you worked too many hours with no rest", 
		"effect": "Unable to work for the rest of the day", 
		"color": "#c03b3b", 
	}, 
	"10": {
		"name": "Lazy", 
		"condition": "you did not go to the gym for more than 3 days", 
		"effect": "You lose fitness every day", 
		"color": "#c03b3b", 
	}, 
	"11": {
		"name": "Sleepy", 
		"condition": "you have nnot slept in a while", 
		"effect": "You consume more energy", 
		"color": "#c03b3b", 
	}, 
}

var days_strigns: = [
	"Monday", 
	"Tuesday", 
	"Wednesday", 
	"Thursday", 
	"Friday", 
	"Saturday", 
	"Sunday", 
]

var months_strings: = [
	"January", "February", "March", "April", "May", "Juin", "July", 
	"August", "September", "October", "November", "December"
]

var char_names = {
	"amber": {"name": "Amber", "default": "Amber"}, 
	"aurora": {"name": "Aurora", "default": "Aurora"}, 
	"lilly": {"name": "Lilly", "default": "Lilly"}, 
	"lana": {"name": "Lana", "default": "Lana"}, 
	"matt": {"name": "Matt", "default": "Matt"}, 
	"clark": {"name": "Clark", "default": "Clark"}, 
	"judith": {"name": "Judith", "default": "Judith"}, 
	"mandy": {"name": "Mandy", "default": "Mandy"}, 
	"jim": {"name": "Jim", "default": "Jim"}, 
	"christy": {"name": "Christy", "default": "Christy"}, 
}


var fitness: = 80.0 setget set_fitness
var health: = 80.0 setget set_health
var happiness: = 80.0 setget set_happiness
var hunger: = 50.0 setget set_hunger

var performance_mulitplier: = 1.0
var payrate_mulitplier: = 1.0

var states_base_values = {
	"base_fitness": 70.0, 
	"base_health": 70.0, 
	"base_happiness": 70.0, 
	"base_hunger": 50.0, 
}


var energy: = 20.0
var max_energy: = 20
var money: = 25.0
var xp: = 0
var rating: = 1.0
var days: = 1
var week: = 1
var time: = 7.0
var sick: = false
var sick_days: = 0
var level: = 1
var inventory = []

var bills = GameData.Bills.new()
var inventory_size = 8
var my_outfit_bag = GameData.OutfitBag.new()
var my_area: int = 0
var prev_area: int = 0
var my_area_scene: String = "HomeEntrance"

var ambushed_today = false
var auto_continue_walking = false
var last_ambush_position: Vector2
var messages: = []
var perks: PoolIntArray = []
var hours_worked_today: = 0.0
var wanted_item: = - 1
var no_workout_days: = 0
var no_sleep_hours: = 0

var day_count: = 31
var month_count: = 1
var year_count: = 2021
var sex_timeline: = SexTimeline.new()

var character: CustomCharacter
var sex_partner: Customer
var sandbox_mode: = false
var partner_weights: = {"0": 1, "1": 1, "2": 1, "3": 1, "4": 1}



func _ready():
	randomize()
	sex_partner = Customer.new()
	sex_partner.generate()
	
	character = CustomCharacter.new()
	character.randomize_character()
	
	
	add_inventory_item(GameData.SHOP_CODES.FOOD_APPLE, 1)
	add_inventory_item(GameData.SHOP_CODES.FOOD_CHICKEN, 1)
	
	
	my_outfit_bag = GameData.OutfitBag.new()
	
	add_basic_outfits()

	

	
	



func set_fitness(val: float):
	fitness = val
	fitness = clamp(fitness, 0, 100)
	update_perks()
	clamp_stats()
	

func set_health(val: float):
	health = val
	health = clamp(health, 0, 100)
	update_perks()
	clamp_stats()
	

func set_happiness(val: float):
	happiness = val
	happiness = clamp(happiness, 0, 100)
	update_perks()
	clamp_stats()
	

func set_hunger(val: float):
	hunger = val
	hunger = clamp(hunger, 0, 100)
	update_perks()
	clamp_stats()
	

func clamp_stats():
	hunger = clamp(hunger, 0, 100)
	happiness = clamp(happiness, 0, 100)
	health = clamp(health, 0, 100)
	fitness = clamp(fitness, 0, 100)
	energy = clamp(energy, 0, MAX_ENERGY)
	update_perks()




func add_basic_outfits():
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.NAKED)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.UNDERWEAR_LINGERIE)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.UNDERWEAR_STRING)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.PANTS_CASUAL1)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.PANTS_YOGA)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.PANTS_SHORTS)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.TOP_LINGERIE_BRA)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.TOP_WORKOUT_BRA)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.HAT_BEANNIE)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.HAT_REDXCAP)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.HAT_TOPHAT)
	my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.GLASSSES_GLASSES1)
	
	if GameData.patreon_build:
		my_outfit_bag.add_outfit(GameData.OUTFIT_CODES.FULLOUTFIT_PATREON_DRESS)
	
	









func regenerate_energy():










	pass

func calculate_date():
	day_count += 1
	
	if (day_count >= 30):
		day_count = 1
		month_count += 1
		
	if (month_count >= 12):
		year_count += 1
		month_count = 1


func day_suffix(d: int):
	if (d == 1):
		return "st"
	elif (d == 2):
		return "nd"
	elif (d == 3):
		return "rd"
	else:
		return "th"


func get_date_string() -> String:
	var date: = ""
	
	date += " , " + str(day_count) + day_suffix(day_count)
	date += " , " + months_strings[month_count - 1]
	date += ", " + str(year_count)
	return date

func get_day_name():
	return days_strigns[days % 7]

func add_perk(perk_id: int):
	if perk_id in perks:
		return false
	else:
		perks.append(perk_id)
		return true

func remove_perk(perk_id: int):
	if has_perk(perk_id):
		for index in range(perks.size()):
			if perks[index] == perk_id:
				perks.remove(index)
				break
		


func has_perk(perk_id: int):
	if perk_id in perks:
		return true
	else:
		return false

func update_perks():
	
	
	if happiness >= 80:
		add_perk(PERKS.HAPPY)
	else:
		remove_perk(PERKS.HAPPY)
	
	
	if health >= 80:
		add_perk(PERKS.HEALTHY)
	else:
		remove_perk(PERKS.HEALTHY)
	
	
	if fitness >= 90:
		add_perk(PERKS.FIT)
	else:
		remove_perk(PERKS.FIT)
	
	
	if hunger >= 100:
		add_perk(PERKS.FULL)
	else:
		remove_perk(PERKS.FULL)
	
	
	if hunger <= 0:
		add_perk(PERKS.STARVING)
	else:
		remove_perk(PERKS.STARVING)
	
	
	if happiness < 20:
		add_perk(PERKS.DEPRESSED)
	else:
		remove_perk(PERKS.DEPRESSED)
	
	
	if hours_worked_today >= 10:
		add_perk(PERKS.TIRED)
	else:
		remove_perk(PERKS.TIRED)
	
	
	
	if no_workout_days >= 3:
		add_perk(PERKS.LAZY)
	else:
		remove_perk(PERKS.LAZY)
	
	
	if no_sleep_hours >= 18:
		add_perk(PERKS.SLEEPY)
	else:
		remove_perk(PERKS.SLEEPY)
		
	
	
	
	
	
	calculate_multipliers()
	
	GameData.emit_signal("update_perks")


func calculate_multipliers():
	Player.payrate_mulitplier = 1
	Player.performance_mulitplier = 1
	
	if has_perk(PERKS.HAPPY):
		performance_mulitplier += 0.5
	
	if has_perk(PERKS.DRUNK):
		performance_mulitplier -= 0.2
	
	if has_perk(PERKS.DEPRESSED):
		performance_mulitplier -= 0.5
		
	if has_perk(PERKS.INFAMOUS):
		payrate_mulitplier -= 0.2

func desire_item():
	if days < 3:
		return
	
	var chance = randi() % 2
	if chance == 0:
		wanted_item = - 1
		return
	
	var affordable_items = []
	
	
	for id in GameData.shop_items.keys():
		var item_data = load(GameData.shop_items[id]) as ShopItem
		if item_data.price <= Player.money:
			if item_data.item_id != - 1:
				affordable_items.append(item_data.item_id)
	
	
	
	if affordable_items.size() > 1:
		wanted_item = affordable_items[randi() % affordable_items.size()]
		
		


func check_story_events():
	if day_count == 1:
		if Player.money > RENT_AMMOUNT:
			Player.money -= 500
			print_debug("You Payed the rent for this month")
		else:
			
			var landlord = Customer.new()
			landlord.skin_index = 0
			landlord.customer_name = "Jim"
			landlord.rewarding = false
			landlord.end_events = 1
			Player.sex_partner = landlord
			GameData.emit_signal("start_dialogue", "rent_payment_start")
			return false
	return true


func capture_initial_vfx_data():
	var data = {
		"money": {"count": money, "icon": load(GameData.money_icon), "type": VFXCounter.COUNTER_TYPE.MONEY}, 
		"hp": {"count": health, "icon": load(GameData.hp_icon), "type": VFXCounter.COUNTER_TYPE.HP}, 
		"fitness": {"count": fitness, "icon": load(GameData.fitness_icon), "type": VFXCounter.COUNTER_TYPE.STAMINA}, 
		"happiness": {"count": happiness, "icon": load(GameData.happiness_icon), "type": VFXCounter.COUNTER_TYPE.HAPPINESS}, 
		"hunger": {"count": hunger, "icon": load(GameData.hunger_icon), "type": VFXCounter.COUNTER_TYPE.HUNGER}, 
		"energy": {"count": energy, "icon": load(GameData.energy_icon), "type": VFXCounter.COUNTER_TYPE.ENERGY}, 
	}
	return data

func get_vfx_data(initial_data: Dictionary) -> Array:
	var returned_data = []
	
	var compare_data = [money, health, fitness, happiness, hunger, energy]
	
	for i in range(initial_data.size()):
		var dict = initial_data.values()[i]
		if dict["count"] != compare_data[i]:
			var item_data = []
			item_data.append(compare_data[i] - dict["count"])
			item_data.append(dict["icon"])
			item_data.append(dict["type"])
			returned_data.append(item_data)
			
	return returned_data


func increace_time(ammount):
	time += ammount
	GameData.emit_signal("update_time")
	no_sleep_hours += ammount
	
	
	var pl = GameData.get_entity("player")
	if pl != null:
		if pl.has_effect(Effects.ID.DRUNK):
			pl.hours_drunk += ammount
			pl.check_effects()
	
	if time > 24:
		time -= 24
		var temp_time = time
		
		next_day()
		
	
func sleep(update_counter = true):
	
	
	if update_counter:
		GameData.emit_signal("update_counters")
	
	var sleepy = has_perk(PERKS.SLEEPY)
	var tti = 8 if not sleepy else 10
	increace_time(tti)
	no_sleep_hours = 0
	hours_worked_today = 0
	
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	if Player.my_outfit_bag.is_naked():
		pl.unlock_achievement(Achievements.IDS.SLEEP_NAKED)


func next_day_util(ars):
	next_day(int(ars[0]))

func next_day(custom_time = null):
	days += 1
	calculate_date()

	var recap_data = capture_initial_vfx_data()

	time += 0.1
	if time > 24:
		time -= 24
	var pl = GameData.get_entity("player")
	if pl != null:
		if pl.has_effect(Effects.ID.DRUNK):
			pl.hours_drunk += 24
			pl.check_effects()
			
	if custom_time != null:
		time = custom_time
		GameData.emit_signal("update_time")
		if energy < 5:
			energy = 5
	
	Player.clamp_stats()

	GameData.emit_signal("day_started")
	GameData.emit_signal("update_messages")
	GameData.get_notification_manager().add_label_notification("Day " + str(Player.days))
	GameData.save_game()


func show_result_vfx(recap_data, global = false, title = "Day Recap", msg = ""):
	var parent = null
	if global:
		parent = get_tree().current_scene
	else:
		parent = get_parent()
		
	var res_con = parent.find_node("GameResultContainer", true, false)
	if res_con != null:

		res_con.render(title, msg)
		var items_data = get_vfx_data(recap_data)
		res_con.clear_vfx()
		for data in items_data:
			res_con.add_vfx(data[0], data[1], data[2])
			
		yield(res_con, "okay")

	else:
		print("Did not find the res containe")

func fetch_messages():
	





	pass


func save_game():
	var outfits_data = my_outfit_bag.encode()
	var save_dict = {
		
		"character": GameData.encode_character(character), 
		"time": time, 
		"level": level, 
		"money": money, 
		"xp": xp, 
		"energy": energy, 
		"rating": rating, 
		"days": days, 
		"sick": sick, 
		"fitness": fitness, 
		"health": health, 
		"happiness": happiness, 
		"hunger": hunger, 
		"inventory": inventory, 
		"outfit_bag": outfits_data, 

		"my_area": my_area, 
		"prev_area": prev_area, 
		"my_area_scene": my_area_scene, 

		"ambushed": ambushed_today, 
		"continue_walking": auto_continue_walking, 
		"messages": messages, 
		"perks": perks, 
		"payrate_mul": payrate_mulitplier, 
		"performance_mul": performance_mulitplier, 
		"hrs_worked": hours_worked_today, 
		"wanted_item": wanted_item, 
		"day_count": day_count, 
		"month_count": month_count, 
		"year_count": year_count, 
		"no_workout_days": no_workout_days, 
		"no_sleep_hours": no_sleep_hours, 
		"bills": bills.encode(), 
		"definitions": DialogicSingleton.get_definitions(), 
		"char_names": char_names, 
		"sandbox_mode": sandbox_mode,
		"partner_weights": partner_weights,
	}
	return save_dict


func new_game_data():
	var c = CustomCharacter.new()
	c.randomize_character()
	my_outfit_bag = GameData.OutfitBag.new()
	add_basic_outfits()
	var outfits_data = my_outfit_bag.encode()
	
	inventory = []
	add_inventory_item(GameData.SHOP_CODES.FOOD_APPLE, 3)
	add_inventory_item(GameData.SHOP_CODES.FOOD_CHICKEN, 2)
	
	
	for name in char_names.keys():
		char_names[name]["name"] = char_names[name]["default"]
		
	var save_dict = {

		"character": GameData.encode_character(c), 
		"time": 7.0, 
		"level": 1, 
		"money": 25, 
		"xp": 0, 
		"energy": 20, 
		"rating": 1.0, 
		"days": 1, 
		"sick": false, 
		"fitness": 80, 
		"health": 80, 
		"happiness": 80, 
		"hunger": 50, 
		"inventory": inventory, 
		"outfit_bag": outfits_data, 

		"my_area": 0, 
		"prev_area": 0, 
		"my_area_scene": "PlayersRoom", 
		"map_opened": false, 
		"ambushed": false, 
		"continue_walking": false, 
		"messages": [], 
		"perks": [], 
		"payrate_mul": 1.0, 
		"performance_mul": 1.0, 
		"hrs_worked": 0, 
		"wanted_item": - 1, 
		"day_count": 31, 
		"month_count": 1, 
		"year_count": 2021, 
		"no_workout_days": 0, 
		"no_sleep_hours": 0, 
		"bills": bills.encode(), 
		"char_names": char_names, 
		"sandbox_mode": false,
		"partner_weights": {"0": 1, "1": 1, "2": 1, "3": 1, "4": 1},
	}
	return save_dict


func load_game(save_dict):
	
	
	character = GameData.decode_character(save_dict["character"])
	time = GameData.read_dict(save_dict, "time", 7.0)
	level = GameData.read_dict(save_dict, "level", 1)
	money = GameData.read_dict(save_dict, "money", 0)
	xp = GameData.read_dict(save_dict, "xp", 100)
	energy = GameData.read_dict(save_dict, "energy", 0)
	rating = GameData.read_dict(save_dict, "rating", 1.0)
	days = GameData.read_dict(save_dict, "days", 1)
	sick = GameData.read_dict(save_dict, "sick", false)
	fitness = GameData.read_dict(save_dict, "fitness", 50)
	health = GameData.read_dict(save_dict, "health", 50)
	hunger = GameData.read_dict(save_dict, "hunger", 50)
	happiness = GameData.read_dict(save_dict, "happiness", 50)
	inventory = GameData.read_dict(save_dict, "inventory", [])
	my_area = GameData.read_dict(save_dict, "my_area", 0)
	prev_area = GameData.read_dict(save_dict, "prev_area", 0)
	my_area_scene = GameData.read_dict(save_dict, "my_area_scene", "")
	sandbox_mode = GameData.read_dict(save_dict, "sandbox_mode", false)
	partner_weights = GameData.read_dict(save_dict, "partner_weights", {"0": 1, "1": 1, "2": 1, "3": 1, "4": 1})

	ambushed_today = GameData.read_dict(save_dict, "ambushed", false)
	auto_continue_walking = GameData.read_dict(save_dict, "continue_walking", false)
	my_outfit_bag = GameData.OutfitBag.new()
	my_outfit_bag.decode(GameData.read_dict(save_dict, "outfit_bag", {}))
	my_outfit_bag.validate()


	messages = GameData.read_dict(save_dict, "messages", [])
	perks = GameData.read_dict(save_dict, "perks", [])
	performance_mulitplier = GameData.read_dict(save_dict, "performance_mul", 1.0)
	payrate_mulitplier = GameData.read_dict(save_dict, "payrate_mul", 1.0)
	hours_worked_today = GameData.read_dict(save_dict, "hrs_worked", 0.0)
	wanted_item = GameData.read_dict(save_dict, "wanted_item", - 1)
	day_count = GameData.read_dict(save_dict, "day_count", 30)
	month_count = GameData.read_dict(save_dict, "month_count", 1)
	year_count = GameData.read_dict(save_dict, "year_count", 2021)
	no_workout_days = GameData.read_dict(save_dict, "no_workout_days", 0)
	no_sleep_hours = GameData.read_dict(save_dict, "no_sleep_hours", 0)
	bills = GameData.Bills.new()
	bills.decode(GameData.read_dict(save_dict, "bills", {}))
	var temp_names = GameData.read_dict(save_dict, "char_names", char_names)
	
	for key in temp_names.keys():
		char_names[key]["name"] = temp_names[key]["name"]
	
	
	var defs = GameData.read_dict(save_dict, "definitions", {})
	if "variables" in defs.keys():
		for dict in defs["variables"]:
			Dialogic.set_variable(dict["name"], dict["value"])
			
	
	move_to_current_area()

func add_inventory_item(id, count):
	var added = false
	for i in inventory:
		if i["id"] == id:
			i["count"] = i["count"] + count
			added = true
	
	if not added:
		if inventory.size() < inventory_size:
			var item = {
				"id": id, 
				"count": count, 
			}
			inventory.append(item)
			added = true
	
	return added


func clear_inventory():
	
	var to_delete = []
	for i in inventory:
		if i["count"] <= 0:
			to_delete.append(i)
		if i["id"] == GameData.SHOP_CODES.ITEM_EMPTY:
			to_delete.append(i)
	
	for d in to_delete:
		inventory.erase(d)


func use_item(id):
	var finished = false
	
	for i in inventory:
		if i["id"] == id:
			
			if i["count"] < 1:
				break
			i["count"] = i["count"] - 1
			
			if wanted_item == id:
				wanted_item = - 1
			
			
			var item_data = load(GameData.shop_items[str(id)]) as ShopItem
			health += item_data.health_change
			fitness += item_data.fitness_change
			energy += item_data.energy_change
			hunger += item_data.hunger_change
			happiness += item_data.happiness_change
			
			
			clamp_stats()
			update_perks()
			
			if i["count"] < 1:
				finished = true
			break
	
	clear_inventory()
	return finished


func add_message(message_id: String):












	pass


func move_to_current_area() -> bool:
	var area_tag = GameData.AREA_MANAGERS[str(my_area)]
	var area_managers = get_tree().get_nodes_in_group(area_tag)
	if not area_managers.empty():
		area_managers[0].enter_area(my_area_scene)
		return true
	else:
		
		var n = get_tree().get_nodes_in_group("city1_area_manager")
		if not n.empty():
			my_area = - 1
			n[0].enter_area(my_area_scene)
			return true
	return false


func move_to(area: int, scene: String):
	prev_area = my_area
	my_area = area
	my_area_scene = scene
	move_to_current_area()


func time_in_range(start, end):
	return time >= start and time < end
