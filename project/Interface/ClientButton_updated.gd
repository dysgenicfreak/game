extends PanelContainer

onready var parties_text = find_node("PartiesLabel")
onready var fparty = find_node("FPartyContainer")
onready var mparty = find_node("MPartyContainer")
onready var time_text = find_node("TimeString")
onready var reward_text = find_node("RewardText")
onready var demands_text = find_node("DemandsText")
onready var energy_text = find_node("EnergyCoseLabel")

var my_client: Customer

func render(client: Customer):
	self.my_client = client
	parties_text.text = client.sex_type
	
	
	fparty.set_count(1)
	mparty.set_count(1)
	
	
	var times = ["30 mins", "60 mins", "90 mins", "120 mins"]
	time_text.text = times[client.max_poses - 1]
	
	
	var money = str((Player.GNH_PAYRATE[client.tier] * client.max_poses + client.wealth))
	reward_text.text = money
	
	
	energy_text.text = str(client.energy_cost)
	
	var dem_text = ""
	for act in client.actions:
		var data = GameData.SexSkills.get_position_data(act)
		dem_text += data.position_label
		dem_text += "\n"
	demands_text.text = dem_text


func _on_SelectButton_pressed() -> void :
	
	if Player.fitness <= 60:
		OkayDialgue.render("Message", "Your fitness is too low!")
		yield(OkayDialgue, "result_done")
		return
	
	
	if Player.has_perk(Player.PERKS.TIRED):
		OkayDialgue.render("Message", "You're character is tired.\nGet some rest")
		yield(OkayDialgue, "result_done")
		return
	
	var has_all_pos = true
	for pos in my_client.actions:
		if not (pos in Player.positions.owned_positions):
			has_all_pos = false
			
	if not has_all_pos:
		OkayDialgue.render("Message", "You do not have all the positions\nthat the client is demanding!\nYou can get more positions from the Sex Shop")
		yield(OkayDialgue, "result_done")
		return
	
	
	if Player.rating >= my_client.tier:
		if (Player.energy >= my_client.energy_cost):
			Player.energy -= my_client.energy_cost
			
			var manager = find_parent("GNHView").find_node("manager")
			manager.done()
			GameData.save_game()
			Player.sex_timeline.reset(my_client)
			var scene = Player.sex_timeline.get_current_action_data().scene_path
			GameData.emit_signal("transition_scene", scene)
		else:
			OkayDialgue.render("Message", "You do not have enough energy")
			yield(OkayDialgue, "result_done")

