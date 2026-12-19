extends Node

const ALLOWED_FROM_HOUR = 21
const ALLOWED_TO_HOUR = 5
const PAY_MULTIPLIER = 0.7
const STD_MULTIPLIER = 1.5
const ENERGY_COST = 5

var client = null
var picker = null


func is_available() -> bool:
	if Player.sandbox_mode:
		return true
	return Player.time >= ALLOWED_FROM_HOUR or Player.time < ALLOWED_TO_HOUR


func street_pay(hotel_total: float) -> float:
	return hotel_total * PAY_MULTIPLIER


func start_flow():
	_safe_start()
	if not is_available():
		OkayDialgue.render("Alley", "The alley is empty right now.")
		return
	if not Player.sandbox_mode and Player.energy < ENERGY_COST:
		OkayDialgue.render("Alley", "You are too tired to work the street.")
		return
	_generate_client()
	DialogueManager._start_dialogue("street_approach")


func _safe_start():
	get_tree().paused = false
	var sex_scenes = GameData.sex_scene_player()
	if sex_scenes != null:
		sex_scenes.purge_all_sex_scenes()
	var game_node = get_node_or_null("/root/Game")
	if game_node != null:
		game_node.visible = true
	var areas_node = get_node_or_null("/root/Game/Areas")
	if areas_node != null:
		areas_node.visible = true


func _generate_client():
	client = Customer.new()
	client.generate(Customer.TIER.PASSENGER)
	client.skin_index = Customer.pick_skin_index(Player.partner_weights)
	client.sick_chance = client.sick_chance * STD_MULTIPLIER


func dialogue_accepted():
	if client == null:
		return
	Player.sex_partner = client
	var gnh_manager = GameData.get_area_manager("gnh")
	if gnh_manager != null:
		gnh_manager.current_room = 0
		if not gnh_manager.is_connected("show_score", self, "_on_service_finished"):
			gnh_manager.connect("show_score", self, "_on_service_finished")
	_show_position_picker()


func _show_position_picker():
	_free_picker()
	picker = load("res://Scenes/Areas/GNH/GNHTimelineMaker/GnhTimelineMaker.tscn").instance()
	add_child(picker)
	picker.init(client.max_poses)


func _free_picker():
	if picker != null:
		picker.visible = false
		picker.queue_free()
		picker = null


func _on_service_finished(money, tip, points, sick):
	if client == null or Player.sex_partner != client:
		return
	var pl = GameData.get_entity("player")
	var performance = 1.0
	if pl != null:
		performance = pl.performance_multiplier
	var hotel_total = (money + tip) * performance
	if not Player.sandbox_mode:
		Player.money -= hotel_total - street_pay(hotel_total)
	_maybe_fine()
	_free_picker()
	var gnh_manager = GameData.get_area_manager("gnh")
	if gnh_manager != null and gnh_manager.is_connected("show_score", self, "_on_service_finished"):
		gnh_manager.disconnect("show_score", self, "_on_service_finished")
	client = null
	GameData.emit_signal("update_counters")
	GameData.save_game()


func _maybe_fine():
	if Player.sandbox_mode:
		return
	if randi() % 10 != 0:
		return
	var fine = min(Player.money, 20)
	Player.money -= fine
	OkayDialgue.render("Fine", "You were fined %d$ in the alley." % fine)
