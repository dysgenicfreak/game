extends "res://Scripts/Classes/LocationManager.gd"

const MAX_CLIENTS = 6
const progress_step = 112
const PAYRATE = 24

export (NodePath) var ing_container_path
export (NodePath) var result_path
export (NodePath) var progress_path


enum INGREDIENTS{
	NONE = - 1, 
	LEMON = 0, 
	HONEY = 1, 
	WHISKEY = 2, 
	BOURBON = 3, 
	SUGAR = 4, 
	ORANGE = 5, 
	VERMOUTH = 6, 
	CHERRY = 7, 
}
onready var indexer = $Indexer
onready var weed_indexer = $WeedIndexer
var indexer_start = 0
var windexer_start = 0
var game_ended = false

var recepies = {
	"Manhattan": [INGREDIENTS.WHISKEY, INGREDIENTS.VERMOUTH, INGREDIENTS.CHERRY], 
	"Old Fashioned": [INGREDIENTS.BOURBON, INGREDIENTS.SUGAR, INGREDIENTS.ORANGE], 
	"Whiskey sour": [INGREDIENTS.WHISKEY, INGREDIENTS.LEMON, INGREDIENTS.HONEY], 
	"Boulevardier ": [INGREDIENTS.BOURBON, INGREDIENTS.VERMOUTH, INGREDIENTS.LEMON], 
}

var clients = []
var drug_index = 0
var current_client = 0
var chosen_ingredients = [INGREDIENTS.NONE, INGREDIENTS.NONE, INGREDIENTS.NONE]
var right_serves = 0
var mixer_buttons = []

func _ready():
	indexer_start = indexer.position.x
	windexer_start = weed_indexer.position.x
	var pl = GameData.get_entity("player")
	var cr = GameData.get_entity("christy")
	if pl != null and cr != null:
		var know_deals = cr.know_deals
		if not pl.has_story_item(StoryItem.ID.BAR_COASTER) and know_deals:
			drug_index = randi() % MAX_CLIENTS
			color_progress(drug_index, Color.yellow)
			weed_indexer.position.x = windexer_start + (drug_index * progress_step)
			weed_indexer.visible = true
		else:
			drug_index = - 10
			weed_indexer.visible = false
	
	GameData.emit_signal("show_ui", false)
	
	mixer_buttons.append($PanelContainer / HBoxContainer / GameScreen / Vbox / IngredientsMixer / VBoxContainer / Mixer / MixedIngredient1)
	mixer_buttons.append($PanelContainer / HBoxContainer / GameScreen / Vbox / IngredientsMixer / VBoxContainer / Mixer / MixedIngredient2)
	mixer_buttons.append($PanelContainer / HBoxContainer / GameScreen / Vbox / IngredientsMixer / VBoxContainer / Mixer / MixedIngredient3)
	clear()
	
	generate_clients()
	render_demand()
	
	$PanelContainer / HBoxContainer / GameScreen / Vbox / ProgressTracker / HBoxContainer / EndTime.text = float_to_time(Player.time + 6)
	$PanelContainer / HBoxContainer / GameScreen / Vbox / ProgressTracker / HBoxContainer / StartTime.text = float_to_time(Player.time)


func generate_clients():
	seed(Player.days)
	clients = []
	for i in range(MAX_CLIENTS):
		var rnd_index = randi() % (recepies.keys().size())
		clients.append(recepies[recepies.keys()[rnd_index]])


func add_ingredient(id: int):
	if game_ended:
		return
		
	for i in chosen_ingredients.size():
		if chosen_ingredients[i] == INGREDIENTS.NONE:
			chosen_ingredients[i] = id
			mixer_buttons[i].render(id)
			render_result()
			return true
	

	return false


func remove_ingredient_at(pos: int):
	if game_ended:
		return
	chosen_ingredients[pos] = INGREDIENTS.NONE
	mixer_buttons[pos].render( - 1)


func clear():
	if game_ended:
		return
	for i in range(3):
		remove_ingredient_at(i)
	
	
	var ing_container = get_node(ing_container_path)
	for child in ing_container.get_children():
		if child.has_method("reset"):
			child.reset()
	
	render_result()

func check_chosen_ingredients():
	for ing in chosen_ingredients:
		if not (ing in clients[current_client]):
			return false
	
	return true


func check_combination_result() -> int:
	var found_recepie = true
	var counter = 0
	for r in recepies.keys():
		
		var recepie = recepies[r]
		found_recepie = true
		for ing in chosen_ingredients:
			if not ing in recepie:
				found_recepie = false
		if found_recepie:
			return counter
			break
		counter += 1
	return - 1


func render_result():
	get_node(result_path).render(check_combination_result())

func render_demand():
	
	var t_node = $PanelContainer / HBoxContainer / GameScreen / Vbox / GameInfo / HB / DemandText
	var i_node = $PanelContainer / HBoxContainer / GameScreen / Vbox / GameInfo / HB / DemandIcon
	
	var recepie_key = null
	var recepie_index = - 1
	for key in recepies.keys():
		var r = recepies[key]
		recepie_index += 1
		if clients[current_client] == r:
			recepie_key = key
			break
	t_node.text = recepie_key
	
	var r = $PanelContainer / HBoxContainer / GameScreen / Vbox / IngredientsMixer / VBoxContainer / Mixer / CocktailResult.textures
	i_node.texture = load(r[recepie_index])

func serve_client():
	if game_ended:
		return
	if check_chosen_ingredients():
		
		right_serves += 1
		color_progress(current_client, Color.green)
		
		if current_client == drug_index:
			print_debug("It is drug deal")
			
			var pl = GameData.get_entity("player")
			if pl != null:
				print_debug("player not null")
				if not pl.has_story_item(StoryItem.ID.BAR_COASTER):
					print_debug("Giving the item")
					pl.add_story_item(StoryItem.ID.BAR_COASTER)
				else:
					print_debug("We alraedyt have itl")
	else:
		color_progress(current_client, Color.red)
		
		pass
	
	
	current_client += 1
	
	
	if current_client >= MAX_CLIENTS:
		end_mini_game()
		return
	
	
	reset_mini_game()
	
	indexer.position.x = indexer_start + (current_client * progress_step)
	
	Player.increace_time(1)

	
	if get_manager() != null:
		if ( not get_manager().is_open()):
			end_mini_game()
			return

func reset_mini_game():
	clear()
	
	render_demand()


func end_mini_game():
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	game_ended = true
	
	
	
	
	pl.work_hours += current_client
	pl.check_effects()
	var money = right_serves * PAYRATE
	Player.money += money * pl.performance_multiplier
	
	var comp_energy = MAX_CLIENTS - current_client
	
	Player.energy += comp_energy
	if current_client > 0:
		get_manager().worked_today = true
		GameData.save_game()
	$ResultContainer.render(money, comp_energy)
	


func exit_mini_game():
	
	GameData.emit_signal("show_ui", true)
	request_scene_change("BarEntrance")


func _on_DetailedActionButton_pressed():
	request_scene_change("BarEntrance")
	



func _on_ServeButton_pressed():
	serve_client()


func float_to_time(time: float) -> String:
	if time > 24:
		time -= 24
	var time_text: String
	var hour = int(time) % 12
	if hour == 0:
		hour = 12
	var pm = " PM" if ((time / 12) > 1.0) else " AM"
	var minutes = fmod(time, 1.0)
	var _fminutes = int(5 * int((minutes * 12)))
	_fminutes = str(_fminutes).pad_zeros(2)
	time_text = str(hour).pad_zeros(2) + ":" + _fminutes + pm

	return time_text


func _on_EndButton_pressed():
	end_mini_game()


func color_progress(index: int, c: Color):
	var cont = get_node(progress_path)
	cont.get_child(index).modulate = c
