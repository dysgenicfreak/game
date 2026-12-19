extends PanelContainer

onready var money_value = find_node("MoneyValue")
onready var safe_value = find_node("SafeValue")
onready var std_value = find_node("STDValue")
var client: Customer


func _ready() -> void :
	render()


func render():
	
	assert (client != null)
	
	
	find_node("Name").text = client.customer_name
	
	
	var actions_text = find_node("Actions")
	for action in client.actions:
		var data = GameData.SexSkills.get_position_data(action)
		actions_text.text += data.position_label
		actions_text.text += "\n"
	
	
	money_value.text = str(client.base_pay)
	safe_value.text = "Yes" if client.protected else "No"
	std_value.text = str(client.sick_potential) + "%"
	
	
	find_node("EnergyCount").text = str(client.energy_cost)


func _on_SelectButon_pressed() -> void :
	if (Player.energy >= client.energy_cost):
		Player.energy -= client.energy_cost
		GameData.save_game()
		Player.sex_timeline.reset(client)
		var scene = Player.sex_timeline.get_current_action_data().scene_path
		GameData.emit_signal("transition_scene", scene)
	else:
		print_debug("not enough energy")
