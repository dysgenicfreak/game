extends "res://Scripts/Classes/LocationManager.gd"

onready var gym_action = $CenterContainer / GymAction
onready var actions = [
	{
		"name": "Lifting", 
		"cost": 5, 
		"icon": load("res://Scenes/Areas/Gym/GymEntrance/GFX/Lifting.png"), 
		"time": 2, 
		"reward": "+20 Health", 
	}, 
	{
		"name": "Pull up", 
		"cost": 3, 
		"icon": load("res://Scenes/Areas/Gym/GymEntrance/GFX/PullUpBar.png"), 
		"time": 2, 
		"reward": "+10 Health", 
	}, 
	{
		"name": "Stretching", 
		"cost": 5, 
		"icon": load("res://Scenes/Areas/Gym/GymEntrance/GFX/Buttons/MartriceNormal.png"), 
		"time": 2, 
		"reward": "+10 Fitness", 
	}, 
]
var current_action = 0

func _ready() -> void :
	button_nodes = {
	"clark": "GymCore/Buttons/ClarkButton", 
	}
	
	
	GameData.connect("entity_updated", self, "show_entities")
	gym_action.connect("execute_action", self, "do_action")
	show_entities()


func request_action(ind: int):
	
	var man = get_manager()
	if man == null:
		return
	
	if not man.is_open():
		DialogueManager._start_dialogue("gym_closed")
		return
	
	
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	if pl.trained_today:
		DialogueManager._start_dialogue("gym_already_trained")
		return
	current_action = ind
	gym_action.render(actions[current_action])


func do_action():
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	if pl.trained_today == true:
		DialogueManager._start_dialogue("gym_already_trained")
		return
	
	if not (Player.energy >= actions[current_action]["cost"]):
		gym_action.render_error("Not enough Energy!")
		return
	
	
	if current_action == 0:
		
		if pl.max_health >= 120:
			pl.inc_hp(20)
		else:
			gym_action.render_error("You need 120 Max hp to perform this action!")
			return
	elif current_action == 1:
		pl.inc_hp(10)
	elif current_action == 2:
		pl.inc_fitness(10)

	
	Player.energy -= actions[current_action]["cost"]
	gym_action.show(false)
	pl.train()
	Player.increace_time(actions[current_action]["time"])
	GameData.save_game()
	GameData.emit_signal("update_counters")
	

func _on_DetailedActionButton_pressed() -> void :
	request_area_change( - 1)


func _on_MatriceButton_pressed():
	request_action(2)


func _on_LiftingButton_pressed():
	request_action(0)


func _on_PullupButton_pressed():
	request_action(1)


func _on_YogaDoorButton_pressed():
	if get_manager() != null:
		if get_manager().is_open():
			DialogueManager._start_dialogue("gym_no_yoga")
		else:
			DialogueManager._start_dialogue("gym_closed")
			


func _on_BathroomDoorButton_pressed():
	pass


func _on_InteractiveButton_pressed():
	
	var cl = GameData.get_entity("clark")
	if cl == null:
		return
	
	cl.interaction()


func _on_PrivateTutoring_pressed():
	var cl = GameData.get_entity("clark")
	if cl == null:
		return
	
	if not cl.is_private_training():
		print("false")
		return
		
	
	DialogueManager._start_dialogue("gym_start_private_lessons")
