extends AreaManager

const BASE_PP = 15
const BASE_PAYRATE = 25

"""
The base hour rate is  : 24 , but we convert the energy here to monety to 
Tier 1 - Half energy workt  [1.5X hour worth]
Tier 2 - Full Energy worth [1.5X Hour worth]
Tier 3 - Full Energy worh [2X Hour worth]
# Energy compensanted if if success is 100% otherwise none
"""
var tier_pay_rate = [BASE_PAYRATE * 1.5, BASE_PAYRATE * 1.5, BASE_PAYRATE * 2]
var energy_compensate_rate = [25, 50, 50]
var tip_rates = [10, 20, 30]
var clients = []
var player_ranking: = 0
var promotion_points = 0
var owned_popularity: = 0
var current_room: = 0
var current_sex_success_ratio = 0.0
var promotion_delay = 0
var promotion_levels = [100, 500, 2500]

signal show_timeline(max_poses)
signal show_score(money, tip, poits, sick)

var rooms = {
	0: [101, 102, 103, 104, 105], 
	1: [201, 202, 203, 204, 205],
	2: [301, 302, 303, 304, 305], 
}


func _ready() -> void :
	
	GameData.connect("day_started", self, "generate_customers")
	GameData.connect("day_started", self, "on_new_day")
	if not GameData.is_connected("update_time", self, "spawn_hourly_clients"):
		GameData.connect("update_time", self, "spawn_hourly_clients")


func spawn_hourly_clients():
	var spawned = false
	for room in rooms[0]:
		if not room_is_empty(room):
			continue
		if Player.sandbox_mode or randf() < 0.25:
			var client = Customer.new()
			client.generate(Customer.TIER.PASSENGER)
			clients.append({
				"client_data": client.export_data(),
				"room": room,
			})
			spawned = true
	if spawned:
		GameData.save_game()


func on_new_day():
	if promotion_delay > 0:
		
		if clients.size() > 0:
			promotion_delay -= 1
		
		if promotion_delay <= 0:
			promotion_points = 0
			generate_customers()
	

func generate_customers():
	randomize()
	clients = []
	if promotion_delay > 0:
		var c = get_vip_client(player_ranking)
		if c == null:
			return
		var c_data = {
			"client_data": c.export_data(), 
			"room": int(floor(rand_range(301, 306)))
		}
		clients.append(c_data)
		GameData.save_game()
		return
	
	var availaible_passenger_rooms = rooms[0].duplicate()
	availaible_passenger_rooms.shuffle()
	var total_passenger_clients = 1 + randi() % 4
	for i in range(total_passenger_clients):
		var c = Customer.new()
		c.generate(Customer.TIER.PASSENGER)
		var client_data = {}
		client_data["client_data"] = c.export_data()
		client_data["room"] = availaible_passenger_rooms.pop_front()
		clients.append(client_data)
	
	
	
	
	GameData.save_game()
	

func get_vip_client(ind: int):
	
	
	if ind == 0:
		var c = Customer.new()
		c.generate()
		var list = [SexPosition.ID.MISSIONARY1]
		c.generate_demands(list)
		return c
	
	
	return null
	

func serve_client_at(room_number: int):
	
	
	var aur = GameData.get_entity("aurora") as EntityMachine
	if aur != null:
		if aur.current_scene == "301" and aur.current_action == "fucking" and room_number == 301:
			if aur.current_story_index == 0:
				aur.show_room_sex_1()
				return
		pass
		
		
	
	var lana = GameData.get_entity("lana")
	if lana == null:
		return
	
	if lana.accepted_at_gnh == false:
		
		DialogueManager._start_dialogue("hotelroom_not_accepted")
		return
	
	var client_data = null
	for client in clients:
		if client["room"] == room_number:
			client_data = client["client_data"]
			break
	

	if client_data == null:
		DialogueManager._start_dialogue("hotelroom_noone")
		return
	
	
	var pl = GameData.get_entity("player")
	if pl != null:
		if pl.has_effect(Effects.ID.STD):
			DialogueManager._start_dialogue("hotel_std_warning")
			return
	
	
	Player.sex_partner = Customer.new()
	Player.sex_partner.build_data(client_data)
	
	if not Player.sandbox_mode and Player.sex_partner.tier > player_ranking:
		print("Your rating is too low to work here")
		DialogueManager._start_dialogue("hotelroom_cant_work")
		return
	
	
	if Player.energy < 5:
		DialogueManager._start_dialogue("not_enough_energy")
		return
		
	
	current_room = room_number
	emit_signal("show_timeline", Player.sex_partner.max_poses)
	


func save():
	var data = .save()
	data["clients"] = clients
	data["player_ranking"] = player_ranking
	data["owned_popularity"] = owned_popularity
	data["promotion_points"] = promotion_points
	data["promotion_delay"] = promotion_delay
	return data


func load(data):
	clients = GameData.read_dict(data, "clients", [])
	player_ranking = GameData.read_dict(data, "player_ranking", 0.0)
	owned_popularity = GameData.read_dict(data, "owned_popularity", 0)
	promotion_points = GameData.read_dict(data, "promotion_points", 0)
	promotion_delay = GameData.read_dict(data, "promotion_delay", 0)
	
	if clients.size() == 0:
		generate_customers()

	print(clients)

func remove_client_at_room(room: int):
	for c in clients.duplicate():
		if c["room"] == room:
			clients.erase(c)


func room_is_empty(room: int):
	for c in clients:
		if c["room"] == room:
			return false
	
	return true


func reward_calcualtor(pay_multiplier = 1.0, std_multiplier = 1.0, street = false):
	var client = Player.sex_partner as Customer
	var pl = GameData.get_entity("player")
	
	var money = 0
	money += tier_pay_rate[client.tier] * client.max_poses
	
	money += current_sex_success_ratio * energy_compensate_rate[client.tier]
	
	
	var tip = 0
	if current_sex_success_ratio == 1:
		if client.tip:
			var base_tip = tip_rates[client.tier]
			tip = ceil(rand_range(2 * base_tip / 3, base_tip))
		else:
			
			
			if pl != null:
				if pl.has_effect(Effects.ID.SEXY):
					if randi() % 2 == 0:
						var base_tip = tip_rates[client.tier]
						tip = ceil(rand_range(2 * base_tip / 3, base_tip))
	
	money += tip
	var paid_money = float(money)
	var paid_tip = float(tip)
	if pay_multiplier != 1.0:
		paid_money = float(money) * pay_multiplier
		paid_tip = float(tip) * pay_multiplier
	
	Player.money += paid_money * pl.performance_multiplier
	
	var points_multiplier = (current_sex_success_ratio - 0.5) * 2
	var points_gained = BASE_PP * points_multiplier
	if not street and promotion_delay <= 0:
		promotion_points += points_gained
		promotion_points = clamp(promotion_points, 0, promotion_levels[player_ranking])
		
		if promotion_points >= promotion_levels[player_ranking]:
			promotion_delay = 3
			generate_customers()
	elif not street:
		
		if current_sex_success_ratio >= 1:
			
			player_ranking += 1
			if player_ranking > owned_popularity:
				owned_popularity = player_ranking
				pl.check_popularity()
			
			promotion_points = 0
		else:
			player_ranking = clamp(player_ranking - 1, 0, 2)
			
			points_gained = - ceil(promotion_levels[player_ranking] * (2 / 4))
			promotion_points = ceil(promotion_levels[player_ranking] * (2 / 4))
			
		
		generate_customers()
		promotion_delay = 0
		GameData.save_game()
			
	
	var sick = false
	var chance = rand_range(0, 100)
	if pl.has_effect(Effects.ID.WEAK):
		chance -= 10
	print("Sick Chance:" + str(chance) + "-Client:" + str(client.sick_chance))
	if chance <= client.sick_chance * std_multiplier:
		sick = true
		
		if pl != null:
			pl.add_effect(Effects.ID.STD)
			pl.std_days = 0
	
	
	if pl.has_effect(Effects.ID.DRUNK):
		
		pl.unlock_achievement(Achievements.IDS.DRUNK_SEX)
	GameData.emit_signal("update_counters")
	GameData.save_game()
	
	Player.increace_time(client.max_poses)
	
	return [paid_money - paid_tip, paid_tip, points_gained, sick]
