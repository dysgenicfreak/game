extends EntityMachine

signal tasks_updated
signal messages_updated
signal achievements_updated
signal stats_updated
signal story_items_updated
signal inventory_updated
signal effects_changed

var starting_areas = [0, 3]
var discovered_areas = starting_areas
var can_do_anal = false
var has_gnh_app = false
var phone_messages = []
var tasks = []
var unlocked_achievements = []
var sex_positions = []
var new_messages = 0 setget set_new_messages, get_new_messages
var new_tasks = 0 setget set_new_tasks, get_new_tasks


var performance_multiplier = 1
var popularity_points = 0
var max_popularity = 100
var health_points = 70
var max_health = 70
var fitness_points = 50
var max_fitness = 70
var happiness_points = 70
var max_happiness = 100
var std_days = 0
var no_workout_days = 0
var work_hours = 0
var hours_drunk = 0
var bathroom_meds_taken = false
var trained_today = false
var private_trained_today = false

var saved_outfits = [
	{
		"name": "Naked", 
		"equipped": [], 
		"presets": Player.character.presets_indexes, 
	}, 
	{
		"name": "Casual", 
		"equipped": [4, 7], 
		"presets": Player.character.presets_indexes, 
	}, 
	{
		"name": "Workout", 
		"equipped": [3, 7], 
		"presets": Player.character.presets_indexes, 
	}, 
	{
		"name": "Outfit 1", 
		"equipped": [], 
		"presets": Player.character.presets_indexes, 
	}, 
	{
		"name": "Outfit 2", 
		"equipped": [], 
		"presets": Player.character.presets_indexes, 
	}, 
	{
		"name": "Outfit 3", 
		"equipped": [], 
		"presets": Player.character.presets_indexes, 
	}, 
	{
		"name": "Outfit 4", 
		"equipped": [], 
		"presets": Player.character.presets_indexes, 
	}, 
	{
		"name": "Outfit 5", 
		"equipped": [], 
		"presets": Player.character.presets_indexes, 
	}, 
]

var gallery_scenes = []


var inventory
var story_items = []
var effects: = {}

func _init():
	inventory = Inventory.new()


func _ready():
	
	GameData.connect("day_started", self, "_on_day_started")
	

func set_new_messages(val: int):
	new_messages = val

func get_new_messages():
	return new_messages
	
func set_new_tasks(val: int):
	new_tasks = val

func get_new_tasks():
	return new_tasks


func inc_happiness(val: int):
	if val == 0:
		return
	happiness_points += val
	happiness_points = clamp(happiness_points, 0, max_happiness)
	check_effects()
	emit_signal("stats_updated")

func inc_hp(val: int):
	if val == 0:
		return
	health_points += val
	health_points = clamp(health_points, 0, max_health)
	check_effects()
	emit_signal("stats_updated")

func inc_fitness(val: int):
	if val == 0:
		return
	fitness_points += val
	fitness_points = clamp(fitness_points, 0, max_fitness)
	check_effects()
	emit_signal("stats_updated")


func discover_area(area_code: int):
	if not (area_code in discovered_areas):
		discovered_areas.append(area_code)
		GameData.save_game()
		
		
		GameData.get_notification_manager().add_okay_notification(
					"New Area Unlocked", 
					GameData.get_area_name(area_code), 
					GameData.get_area_texture(area_code)
				)
		
		
		check_tasks()


func recieve_message(message_id: int):
	if PhoneMessage.get_message_data(message_id) == null:
		
		breakpoint
	
	for msg in phone_messages:
		if msg["id"] == message_id:
			return
	
	var msg = {}
	msg["id"] = message_id
	msg["date"] = Player.days
	msg["time"] = Player.time
	phone_messages.append(msg)
	new_messages += 1
	var m_data = load(PhoneMessage.get_message_data(message_id)) as PhoneMessage
	GameData.get_notification_manager().add_label_notification("New Message from " + m_data.sender_name, m_data.sender_icon)
	emit_signal("messages_updated")
	GameData.save_game()


func unlock_achievement(ach_id: int):
	if Achievements.get_achievement_data(ach_id) == null:
		
		breakpoint
	
	for ach in unlocked_achievements:
		if ach == ach_id:
			return
	
	unlocked_achievements.append(ach_id)
	GameData.get_notification_manager().add_label_notification("Achievement unlocked!")
	emit_signal("achievements_updated")


func add_task(task_id: int):
	
	if Tasks.get_task_data(task_id) == null:
		
		breakpoint
		
	for task in tasks:
		if task_id == task["id"]:
			return
	
	var task = {}
	task["id"] = task_id
	task["completed"] = false
	
	tasks.append(task)
	new_tasks += 1
	
	var t_data = load(Tasks.get_task_data(task["id"])) as Tasks
	GameData.get_notification_manager().add_label_notification("New Task Added : [" + t_data.task_title + "]", Tasks.get_tasks_icon())
	emit_signal("tasks_updated")
	GameData.save_game()


func complete_task(task_id: int):
	for task in tasks:
		if task_id == task["id"]:
			task["completed"] = true
			GameData.save_game()
			emit_signal("tasks_updated")
			var t_data = load(Tasks.get_task_data(task["id"])) as Tasks
			GameData.get_notification_manager().add_label_notification("Task Completed : [" + t_data.task_title + "]", Tasks.get_tasks_icon())


func add_sex_position(id: int):
	if SexPosition.get_position_data(id) == null:
		
		breakpoint
		return
	
	if not (id in sex_positions):
		sex_positions.append(id)
		GameData.save_game()


func add_effect(id: int):













	if not str(id) in effects.keys():
		effects[str(id)] = true
		emit_signal("effects_changed")


		var data = load(Effects.get_effect_data(int(id))) as Effects
		GameData.get_notification_manager().add_label_notification(data.notification_message)
		return true
	else:
		if not effects[str(id)]:
			effects[str(id)] = true
			emit_signal("effects_changed")


			var data = load(Effects.get_effect_data(int(id))) as Effects
			GameData.get_notification_manager().add_label_notification(data.notification_message)
			return true
	return false


func remove_effect(id: int):






	if str(id) in effects.keys():
		if effects[str(id)]:
			effects[str(id)] = false
			emit_signal("effects_changed")
			return true
	return false


func has_effect(id: int):

	if str(id) in effects.keys():
		return effects[str(id)]
	else:
		return false


func add_starting_sex_positions():
	add_sex_position(SexPosition.ID.COWGIRL1)
	add_sex_position(SexPosition.ID.DOGGYSTYLE1)
	add_sex_position(SexPosition.ID.BJ1)


func add_story_item(id: int):
	if not (id in story_items):
		var data = StoryItem.get_item_data(id)
		if data != null:
			story_items.append(id)
			emit_signal("story_items_updated")
			
			
			var item_icon = data.item_texture
			GameData.get_notification_manager().add_label_notification("New Item added", item_icon)
			
			check_positions()
			
			
			if id == StoryItem.ID.SEX_CATALOGUE:
				
				get_node("/root/Game/Interface/StatsContainer/InterfaceWindows").show_window(3)
				pass
			return true
		
	return false


func remove_story_item(id: int):
	story_items.erase(id)
	emit_signal("story_items_updated")
	GameData.save_game()


func add_inventory_item(id: int, ammount: int):
	inventory.add_item(id, ammount)
	emit_signal("inventory_updated")


func use_inventory_item(id: int):
	
	
	if id == InventoryItem.ID.STD_MEDS and ( not has_effect(Effects.ID.STD)):
		DialogueManager._start_dialogue("inventory_item_no_need")
		return
	
	
	
	
	if inventory.use_item(id):
		
		print("Using item inside player")
		var data = InventoryItem.get_item_data(id) as InventoryItem
		inc_fitness(data.fitness_restored)
		inc_happiness(data.happiness_restored)
		inc_hp(data.hp_restored)
		Player.energy += data.energy_restored
		
		
		
		if id == InventoryItem.ID.BEER:
			
			var rand = rand_range(0, 1)
			if rand < 0.25:
				hours_drunk = 0
				add_effect(Effects.ID.DRUNK)
		
		
		if id == InventoryItem.ID.STD_MEDS:
			remove_effect(Effects.ID.STD)
			std_days = 0
		
		
		emit_signal("inventory_updated")
		GameData.emit_signal("update_counters")


func has_story_item(id: int):
	return (id in story_items)


func unlock_scene(scene_id: int):
	if not (scene_id in gallery_scenes):
		gallery_scenes.append(scene_id)


func sleep():
	
	var slp_time = 8
	if has_effect(Effects.ID.LAZY):
		slp_time += 2
	Player.increace_time(slp_time)
	var recover = 10
	if has_effect(Effects.ID.DEPRESSED):
		recover -= 2
	if has_effect(Effects.ID.HEALTHY):
		recover += 2
	Player.energy += recover
	
	
	if remove_effect(Effects.ID.TIRED):
		work_hours = 0
	GameData.emit_signal("update_counters")
	GameData.emit_signal("update_time")
	
	if Player.my_outfit_bag.is_naked():
		unlock_achievement(Achievements.IDS.SLEEP_NAKED)
	
func take_nap():
	
	var slp_time = 4
	if has_effect(Effects.ID.LAZY):
		slp_time += 1
	Player.increace_time(slp_time)
	var recover = 5
	if has_effect(Effects.ID.DEPRESSED):
		recover -= 1
	if has_effect(Effects.ID.HEALTHY):
		recover += 1
	
	if remove_effect(Effects.ID.TIRED):
		work_hours = 0
	else:
		Player.energy += recover
	GameData.emit_signal("update_counters")
	GameData.emit_signal("update_time")


func train():
	
	if trained_today:
		return
	
	if has_effect(Effects.ID.TIRED):
		DialogueManager._start_dialogue("gym_workout_tired")
		return
	
	trained_today = true
	DialogueManager._start_dialogue("gym_after_workout")
	remove_effect(Effects.ID.LAZY)
	no_workout_days = 0
	check_effects()


func private_train(fit = false):
	if private_trained_today:
		DialogueManager._start_dialogue("gym_already_trained")
		return
	
	
	if fit and max_fitness >= 90:
		DialogueManager._start_dialogue("private_lessons_lock")
		return
	
	if not fit and max_health >= 90:
		DialogueManager._start_dialogue("private_lessons_lock")
		return
	
	if has_effect(Effects.ID.TIRED):
		DialogueManager._start_dialogue("gym_workout_tired")
		return
	
	remove_effect(Effects.ID.LAZY)
	check_effects()
	
	if fit:
		if max_fitness < 150:
			max_fitness += 10
		else:
			
			return
	else:
		if max_health < 150:
			max_health += 10
		else:
			
			return
	
	DialogueManager._start_dialogue("gym_after_workout")
	emit_signal("stats_updated")
	private_trained_today = true
	no_workout_days = 0



func check_positions():
	if has_story_item(StoryItem.ID.MAGAZINE_BOOB_JOB_1):
		add_sex_position(SexPosition.ID.BOOBJOB1)
	
	
	if has_story_item(StoryItem.ID.MAGAZINE_ANAL_1):
		add_sex_position(SexPosition.ID.MISSIONARY1)


func check_tasks():
	
	if GameData.AREA_CODES.SEX_SHOP in discovered_areas:
		add_task(Tasks.IDS.USE_DILDO)


func check_effects():
	
	if fitness_points == max_fitness:
		add_effect(Effects.ID.SEXY)
	else:
		remove_effect(Effects.ID.SEXY)
	
	
	if std_days >= 2:
		if remove_effect(Effects.ID.STD):
			std_days = 0
	
	
	if happiness_points == max_happiness:
		add_effect(Effects.ID.HAPPY)
	else:
		remove_effect(Effects.ID.HAPPY)
	
	
	if hours_drunk >= 6:
		print(effects)
		var d = remove_effect(Effects.ID.DRUNK)
		effects.erase(Effects.ID.DRUNK)
		print(effects)
	
	
	
	
	if happiness_points <= 30:
		add_effect(Effects.ID.DEPRESSED)
	else:
		remove_effect(Effects.ID.DEPRESSED)
	
	
	if no_workout_days >= 3 and Player.days > 5:
		add_effect(Effects.ID.LAZY)
	else:
		if has_effect(Effects.ID.LAZY):
			remove_effect(Effects.ID.LAZY)
			no_workout_days = 0
	
	
	if health_points == max_health:
		add_effect(Effects.ID.HEALTHY)
	else:
		remove_effect(Effects.ID.HEALTHY)
			
	
	
	
	if health_points <= 30:
		add_effect(Effects.ID.WEAK)
	else:
		remove_effect(Effects.ID.WEAK)
	
	
	
	if work_hours >= 14:
		add_effect(Effects.ID.TIRED)
	else:
		remove_effect(Effects.ID.TIRED)
			
	
	
	
	var hlth = 1 if has_effect(Effects.ID.HAPPY) else 0
	var trd = 1 if has_effect(Effects.ID.TIRED) else 0
	
	performance_multiplier = 1 + (0.1 * hlth) + ( - 0.2 * trd)
	
	GameData.save_game()


func check_popularity():
	var gnh_man = GameData.get_area_manager("gnh").owned_popularity
	popularity_points = gnh_man
	emit_signal("stats_updated")


func _on_day_started():
	"""
	This function is connected on the ready functions to check for events 
	"""
	
	if not (GameData.AREA_CODES.GYM in discovered_areas):
		if Player.days >= 4:
			discover_area(GameData.AREA_CODES.GYM)
			discover_area(GameData.AREA_CODES.SEX_SHOP)
	
	
	trained_today = false
	private_trained_today = false
	
	if has_effect(Effects.ID.DEPRESSED):
		inc_happiness( - 10)
	
	if has_effect(Effects.ID.LAZY):
		inc_fitness( - 10)
	
	if has_effect(Effects.ID.STD):
		inc_hp( - 10)
	
	
	if Player.days >= 4:
		no_workout_days += 1
	if has_effect(Effects.ID.STD):
		std_days += 1
	check_effects()


func init_story():
	add_task(Tasks.IDS.SUPERMARKET_SHIFT)
	recieve_message(PhoneMessage.IDS.RENT_PAYMENT)
	pass



func save() -> Dictionary:
	var data = .save()
	data["discovered_areas"] = discovered_areas
	data["can_do_anal"] = can_do_anal
	data["has_gnh_app"] = has_gnh_app
	data["phone_messages"] = phone_messages
	data["tasks"] = tasks
	data["unlocked_achievements"] = unlocked_achievements
	data["sex_positions"] = sex_positions
	data["new_messages"] = new_messages
	data["new_tasks"] = new_tasks
	
	data["popularity_points"] = popularity_points
	data["max_popularity"] = max_popularity
	data["health_points"] = health_points
	data["max_health"] = max_health
	data["fitness_points"] = fitness_points
	data["max_fitness"] = max_fitness
	data["happiness_points"] = happiness_points
	data["max_happiness"] = max_happiness
	data["gallery_scenes"] = gallery_scenes
	
	data["inventory"] = inventory.export_data()
	data["story_items"] = story_items
	data["effects_dict"] = effects
	data["std_days"] = std_days
	data["hours_drunk"] = hours_drunk
	data["no_workout_days"] = no_workout_days
	data["work_hours"] = work_hours
	data["performance_multiplier"] = performance_multiplier
	data["bathroom_meds_taken"] = bathroom_meds_taken
	data["trained_today"] = trained_today
	data["private_trained_today"] = private_trained_today
	data["saved_outfits"] = saved_outfits
	
	return data


func load(data: Dictionary):
	.load(data)
	discovered_areas = GameData.read_dict(data, "discovered_areas", starting_areas)
	can_do_anal = GameData.read_dict(data, "can_do_anal", false)
	has_gnh_app = GameData.read_dict(data, "has_gnh_app", false)
	phone_messages = GameData.read_dict(data, "phone_messages", [])
	tasks = GameData.read_dict(data, "tasks", [])
	unlocked_achievements = GameData.read_dict(data, "unlocked_achievements", [])
	sex_positions = GameData.read_dict(data, "sex_positions", [])
	new_messages = GameData.read_dict(data, "new_messages", 0)
	new_tasks = GameData.read_dict(data, "new_tasks", 0)
	
	popularity_points = GameData.read_dict(data, "popularity_points", 0)
	max_popularity = GameData.read_dict(data, "max_popularity", 100)
	health_points = GameData.read_dict(data, "health_points", 70)
	max_health = GameData.read_dict(data, "max_health", 70)
	fitness_points = GameData.read_dict(data, "fitness_points", 50)
	max_fitness = GameData.read_dict(data, "max_fitness", 70)
	happiness_points = GameData.read_dict(data, "happiness_points", 70)
	max_happiness = GameData.read_dict(data, "max_happiness", 100)
	
	var inv_data = GameData.read_dict(data, "inventory", {})
	story_items = GameData.read_dict(data, "story_items", [])
	
	effects = GameData.read_dict(data, "effects_dict", {})
	std_days = GameData.read_dict(data, "std_days", 0)
	hours_drunk = GameData.read_dict(data, "hours_drunk", 0)
	no_workout_days = GameData.read_dict(data, "no_workout_days", 0)
	work_hours = GameData.read_dict(data, "work_hours", 0)
	performance_multiplier = GameData.read_dict(data, "performance_multiplier", 1)
	bathroom_meds_taken = GameData.read_dict(data, "bathroom_meds_taken", false)
	trained_today = GameData.read_dict(data, "trained_today", false)
	private_trained_today = GameData.read_dict(data, "private_trained_today", false)
	saved_outfits = GameData.read_dict(data, "saved_outfits", saved_outfits)


	inventory.build_data(inv_data)
	
	gallery_scenes = GameData.read_dict(data, "gallery_scenes", [])

	
	add_starting_sex_positions()
	
	
	check_tasks()
	check_positions()
	check_effects()
	check_popularity()
	
	
	emit_signal("messages_updated")
	emit_signal("tasks_updated")
	emit_signal("achievements_updated")
	emit_signal("stats_updated")
	emit_signal("story_items_updated")
	emit_signal("inventory_updated")
	emit_signal("effects_changed")

