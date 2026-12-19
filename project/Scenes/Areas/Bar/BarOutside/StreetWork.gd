extends Node

const ALLOWED_FROM_HOUR = 21
const ALLOWED_TO_HOUR = 5
const PAY_MULTIPLIER = 0.7
const STD_MULTIPLIER = 1.5
const ENERGY_COST = 5

var client = null
var timeline_maker = null
var accepted = false
var declined = false
var forced_random = null


func _ready():
	timeline_maker = load("res://Scenes/Areas/GNH/GNHTimelineMaker/GnhTimelineMaker.tscn").instance()
	timeline_maker.street_work = self
	add_child(timeline_maker)
	timeline_maker.visible = false


func is_available():
	if Player.sandbox_mode:
		return true
	return Player.time >= ALLOWED_FROM_HOUR or Player.time <= ALLOWED_TO_HOUR


func start():
	if not is_available():
		show_popup("Alley", "The alley is empty.")
		return
	if Player.energy < ENERGY_COST:
		show_popup("Alley", "Not enough energy.")
		return
	accepted = false
	declined = false
	client = Customer.new()
	client.generate(Customer.TIER.PASSENGER)
	Player.sex_partner = client
	DialogueManager._start_dialogue("street_approach")
	if DialogueManager.get_child_count() > 0:
		var dialogue = DialogueManager.get_child(DialogueManager.get_child_count() - 1)
		dialogue.connect("timeline_end", self, "_on_street_approach_ended")


func accept_street_client():
	accepted = true


func decline_street_client():
	declined = true


func _on_street_approach_ended(_timeline_name):
	if accepted:
		accepted = false
		open_position_selector()
	elif declined:
		declined = false
		DialogueManager._start_dialogue("street_decline")


func open_position_selector():
	if client == null or timeline_maker == null:
		return
	if Player.energy < ENERGY_COST:
		show_popup("Alley", "Not enough energy.")
		return
	timeline_maker.visible = true
	timeline_maker.init(client.max_poses)


func on_positions_chosen(ids, total_rights, total_dems):
	if client == null or ids.empty():
		return
	var manager = GameData.get_area_manager("gnh")
	var controller = GameData.sex_scene_player()
	if manager == null or controller == null:
		return
	if Player.energy < ENERGY_COST:
		show_popup("Alley", "Not enough energy.")
		return
	Player.sex_partner.max_poses = ids.size()
	if Player.sandbox_mode or total_dems == 0:
		manager.current_sex_success_ratio = 1.0
	else:
		manager.current_sex_success_ratio = total_rights / total_dems
	Player.energy -= ENERGY_COST
	GameData.emit_signal("update_counters")
	controller.street_work = self
	controller.start_timeline(ids)


func on_street_service_finished():
	var manager = GameData.get_area_manager("gnh")
	if manager != null and Player.sex_partner != null:
		manager.reward_calcualtor(PAY_MULTIPLIER, STD_MULTIPLIER, true)
		maybe_fine()
	client = null


func maybe_fine():
	if Player.sandbox_mode or not roll(0.1):
		return
	var amount = min(Player.money, 20)
	Player.money -= amount
	show_popup("Fine", "Cash removed: " + str(amount))
	GameData.save_game()


func roll(probability):
	if probability >= 1.0:
		return true
	if forced_random == null:
		return randf() < probability
	return forced_random < probability


func show_popup(title, text):
	var manager = GameData.get_notification_manager()
	if manager != null:
		manager.add_okay_notification(title, text)
