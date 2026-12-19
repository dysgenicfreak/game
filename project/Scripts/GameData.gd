extends Node

const MAX_DAYS = 6
const conf_path = "user://settings.cfg"
const DEBUG_VERBOSE = false


signal transition_scene(scene, transition_type)
signal update_counters
signal update_inventory
signal update_perks
signal announce_day
signal day_started
signal update_messages
signal show_wanteditem
signal update_time
signal show_ui(hide)
signal character_speaking
signal entity_updated


enum GAME_STATES{
	PLAYING, 
	PAUSED, 
	DIALOGUE, 
}

enum SHOP_CODES{
	ITEM_EMPTY = - 1, 
	FOOD_APPLE = 100, 
	FOOD_CHICKEN = 101, 
	FOOD_BACON = 102, 
	FOOD_BEER = 103, 
	FOOD_BREAD = 104, 
	FOOD_CHEESE = 106, 
	FOOD_CHICKEN_LEG = 107, 
	FOOD_EGGS = 108, 
	FOOD_FISH = 109, 
	FOOD_JERKY = 110, 
	FOOD_PIEAPPLE = 111, 
	FOOD_PIELEMON = 112, 
	FOOD_PIEPUMPKIN = 113, 
	FOOD_PRETZEL = 114, 
	FOOD_SAUSAGE = 115, 
	FOOD_SHRIMP = 116, 
	FOOD_STEAK = 117, 
	FOOD_SUSHI = 118, 
	FOOD_WHISKY = 119, 
	FOOD_WINE = 120, 
}

var shop_items = {
	str(SHOP_CODES.ITEM_EMPTY): "res://Resources/ShopItems/Empty.tres", 
	str(SHOP_CODES.FOOD_CHICKEN): "res://Resources/ShopItems/Chicken.tres", 
	str(SHOP_CODES.FOOD_APPLE): "res://Resources/ShopItems/Apple.tres", 
	str(SHOP_CODES.FOOD_BEER): "res://Resources/ShopItems/Beer.tres", 
	str(SHOP_CODES.FOOD_BREAD): "res://Resources/ShopItems/Bread.tres", 
	str(SHOP_CODES.FOOD_CHEESE): "res://Resources/ShopItems/Cheese.tres", 
	str(SHOP_CODES.FOOD_EGGS): "res://Resources/ShopItems/Eggs.tres", 
	str(SHOP_CODES.FOOD_WHISKY): "res://Resources/ShopItems/Whisky.tres", 
	str(SHOP_CODES.FOOD_WINE): "res://Resources/ShopItems/Wine.tres", 
}

enum OUTFIT_CODES{
	NAKED = 0, 
	UNDERWEAR_STRING = 1, 
	UNDERWEAR_LINGERIE = 2, 
	PANTS_YOGA = 3, 
	PANTS_CASUAL1 = 4, 
	PANTS_SHORTS = 5, 
	TOP_LINGERIE_BRA = 6, 
	TOP_WORKOUT_BRA = 7, 
	HAT_REDXCAP = 8, 
	HAT_TOPHAT = 9, 
	HAT_BEANNIE = 10, 
	GLASSSES_GLASSES1 = 11, 
	HAT_DISCORD_HEADSET = 12, 
	FULLOUTFIT_PATREON_DRESS = 13, 
}

var outfits_data = {
	str(OUTFIT_CODES.NAKED): "res://Player/Clothes/Resources/00_Naked.tres", 
	str(OUTFIT_CODES.UNDERWEAR_STRING): "res://Player/Clothes/Resources/01_underwear_string.tres", 
	str(OUTFIT_CODES.UNDERWEAR_LINGERIE): "res://Player/Clothes/Resources/02_underwear_lingerie.tres", 
	str(OUTFIT_CODES.PANTS_YOGA): "res://Player/Clothes/Resources/03_pants_yoga.tres", 
	str(OUTFIT_CODES.PANTS_CASUAL1): "res://Player/Clothes/Resources/04_pants_casual.tres", 
	str(OUTFIT_CODES.PANTS_SHORTS): "res://Player/Clothes/Resources/05_pants_shorts.tres", 
	str(OUTFIT_CODES.TOP_LINGERIE_BRA): "res://Player/Clothes/Resources/06_top_lingerie_bra.tres", 
	str(OUTFIT_CODES.TOP_WORKOUT_BRA): "res://Player/Clothes/Resources/07_top_workout_bra.tres", 
	str(OUTFIT_CODES.HAT_REDXCAP): "res://Player/Clothes/Resources/08_hat_redx_cap.tres", 
	str(OUTFIT_CODES.HAT_TOPHAT): "res://Player/Clothes/Resources/09_hat_tophat.tres", 
	str(OUTFIT_CODES.HAT_BEANNIE): "res://Player/Clothes/Resources/10_hat_beannie.tres", 
	str(OUTFIT_CODES.GLASSSES_GLASSES1): "res://Player/Clothes/Resources/11_glasses_glasses1.tres", 
	str(OUTFIT_CODES.HAT_DISCORD_HEADSET): "res://Player/Clothes/Resources/12_hat_discord_headset.tres", 
	str(OUTFIT_CODES.FULLOUTFIT_PATREON_DRESS): "res://Player/Clothes/Resources/13_fulloutfit_patreon_outfit.tres", 
}

enum AREA_CODES{
	CITY1 = - 1, 
	HOME = 0, 
	GNH_HOTEL = 1, 
	GYM = 2, 
	SUPERMARKET = 3, 
	CINEMA = 4, 
	SEX_SHOP = 5, 
	BAR = 6, 
	CLOTHES_STORE = 7, 
	PHARMACY = 8, 
	YOGA = 9, 
	PHOTO_STUDIO = 10, 
}

var AREA_MANAGERS = {
	"-1": "city1_area_manager", 
	"0": "home_area_manager", 
	"1": "gnh_area_manager", 
	"2": "gym_area_manager", 
	"3": "supermarket_area_manager", 
	"4": "cinema_area_manager", 
	"5": "sex_shop_area_manager", 
	"6": "bar_area_manager", 
	"7": "clothesshop_area_manager", 
	"8": "pharmacy_area_manager", 
	"9": "yoga_area_manager", 
	"10": "photo_studio_area_manager", 
}

var ENTITIES_PATHS = {
	"landlord": "/root/Game/Entities/Characters/Landlord", 
	"supermarket_manager": "/root/Game/Entities/Characters/SupermarketManager", 
	"player": "/root/Game/Entities/Characters/Player", 
	"lilly": "/root/Game/Entities/Characters/Lilly", 
	"matt": "/root/Game/Entities/Characters/Matt", 
	"lana": "/root/Game/Entities/Characters/Lana", 
	"mandy": "/root/Game/Entities/Characters/Mandy", 
	"clark": "/root/Game/Entities/Characters/Clark", 
	"amber": "/root/Game/Entities/Characters/Amber", 
	"judith": "/root/Game/Entities/Characters/Judith", 
	"aurora": "/root/Game/Entities/Characters/Aurora", 
	"christy": "/root/Game/Entities/Characters/Christy", 
	
	"weed_plant": "/root/Game/Entities/Objects/WeedPlant", 
}

var MANAAGERS_PATHS = {
	"gnh": "/root/Game/Areas/GNHAreaManager", 
	"home": "/root/Game/Areas/HomeAreaManager", 
	"bar": "/root/Game/Areas/BarAreaManagerr", 
	"supermarket": "/root/Game/Areas/SupermarketAreaManager", 
	"gym": "/root/Game/Areas/GymAreaManager", 
	"photo_studio": "/root/Game/Areas/PhotoStudioAreaManager", 
	"sex_shop": "/root/Game/Areas/SexShopAreaManager", 
}

var PHONE_MESSAGES = {
	"1": "res://Resources/Messages/Lilli_test_msg.tres", 
	"RentPayment": "res://Resources/Messages/RentMessage.tres", 
	"JobAcceptance": "res://Resources/Messages/JobAcceptance.tres", 
}

enum Expressions{
	Normal, 
	Happy, 
	Surprised, 
	Sad, 
	Gaped, 
}

onready var customer_names = read_json("res://Scripts/custom_names.json")

var hp_icon = "res://Interface/gfx/Icons/Heart2.png"
var money_icon = "res://Interface/gfx/Cash.png"
var energy_icon = "res://Interface/gfx/Energy.png"
var fitness_icon = "res://Interface/gfx/Icons/DumbellIocn.png"
var happiness_icon = "res://Interface/gfx/Icons/HappyIcon.png"
var rating_icon = "res://Interface/gfx/Rating.png"
var hunger_icon = "res://Interface/gfx/Icons/food.png"

var saved_files = [
	"user://saved_data1.gnd", 
	"user://saved_data2.gnd", 
	"user://saved_data3.gnd", 
]
var game_version: = "V0.2.2 alpha"
var load_index: = 0
var patreon_build: = OS.has_feature("patreon")
var pause_menu = preload("res://Interface/Views/PauseMenu/PauseMenu.tscn")
var game_state = GAME_STATES.PAUSED
var last_game_state = null
var current_dialoge: Dictionary
var return_scene: String
var trans_data
var discomode_ended = false
var tut_done = false
var player_moving = false

onready var char_icons = {
	"amber": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/AmberIcon.png"), 
	"aurora": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/AuroraIcon.png"), 
	"christy": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/ChristyIcon.png"), 
	"clark": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/ClarkIcon.png"), 
	"judith": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/JudithIcon.png"), 
	"lana": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/LanaIcon.png"), 
	"jim": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/LandlordIcon.png"), 
	"lilly": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/LillyIcon.png"), 
	"mandy": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/MandyIcon.png"), 
	"matt": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/MattIcon.png"), 
	"unknown": load("res://Interface/PlayerUI/Phone/GFX/CharacterIcons/UnknownSpeaker.png"), 
}
	

func _ready():
	
	if OS.has_feature("editor"):
		patreon_build = true

	if (patreon_build):
		print_debug("Patreon Build is enabeled")
	else:
		print_debug("Patreon Build is not enabeled")


func _process(_delta: float) -> void :
	if Input.is_action_just_pressed("escape"):
		pause()


func read_json(path: String):
	var names = []
	var file = File.new()
	var err = file.open(path, File.READ)
	if err != OK:
		print("WARNING: could not open " + path + " (error " + str(err) + "), skipping")
		return names
	var data = file.get_as_text()
	file.close()
	for name in data.split("\n"):
		names.append(name)
	return names
	















func save_game(new_game = false):

	load_index = clamp(load_index, 0, saved_files.size() - 1)
	
	var game_file = File.new()
	var err = game_file.open(saved_files[load_index], File.READ)
	
	var savable_dict = {}
	if err == OK:
		if not new_game:
			savable_dict = parse_json(game_file.get_line())
		else:
			savable_dict = {}
	if not (savable_dict is Dictionary):
		savable_dict = {}
		
	game_file.close()
	var write_err = game_file.open(saved_files[load_index], File.WRITE)
	if write_err != OK:
		print("WARNING: could not open save file for writing (error " + str(write_err) + "), save skipped")
		return
	if not new_game:
		savable_dict["player"] = Player.save_game()
	else:
		savable_dict["player"] = Player.new_game_data()
		print("saving new player data")
	
	
	for savable in get_tree().get_nodes_in_group("savable"):
		var inst_id = savable.get_guid()
		savable_dict[str(inst_id)] = savable.save()

	
	game_file.store_line(to_json(savable_dict))
	game_file.close()
	


func load_game(index = - 1):

	load_index = clamp(load_index, 0, saved_files.size() - 1)
	if (index != - 1):
		load_index = index
	var loaded_game_file = File.new()
	var err_code = loaded_game_file.open(saved_files[load_index], File.READ)
	
	var data = {}
	if err_code == OK:
		data = parse_json(loaded_game_file.get_line())
		if not (data is Dictionary):
			data = {}
		
		if index == - 1:
			if data.has("player"):
				Player.load_game(data["player"])
		
		
		for savable in get_tree().get_nodes_in_group("savable"):
			var inst_id = savable.get_guid()
			if (inst_id in data.keys()):
				var inst_dict = data[str(inst_id)]
				if inst_dict != null:
					savable.load(inst_dict)
			else:
				print_debug("Could not find the savable data of an instance")
	
	loaded_game_file.close()
	
	if err_code == OK:
		return data
	else:
		return null


func get_object_data(guid: String):
	
	var loaded_game_file = File.new()
	var err_code = loaded_game_file.open(saved_files[load_index], File.READ)
	
	var data = {}
	if err_code == OK:
		data = parse_json(loaded_game_file.get_line())
		if not (data is Dictionary):
			data = {}

		if (guid in data.keys()):
			return data[guid]
		else:
			return null
	return null


func encode_character(character):
	var c = {
		"name": character.name, 
		"boob_size_index": character.boob_size_index, 
		"ass_size_index": character.ass_size_index, 
		"skin_index": character.skin_index, 
		"hair_index": character.hair_index, 
		"hair_color_index": character.hair_color_index, 
		"mouth_index": character.mouth_index, 
		"mouth_color_index": character.mouth_color_index, 
		"brow_index": character.brow_index, 
		"eye_color_index": character.eye_color_index, 
		"eye_style_index": character.eye_style_index, 
		"face_acc_index": character.face_acc_index, 
		"pubic_hair_index": character.pubic_hair_index, 
		"outfit": character.outfit, 
		"outfit_colors": character.outfit_colors, 
		"presets_indexes": character.presets_indexes, 
	}
	return c


func decode_character(data):
	var character = CustomCharacter.new()
	character.name = data["name"]
	character.boob_size_index = data["boob_size_index"]
	character.ass_size_index = data["ass_size_index"]
	character.skin_index = data["skin_index"]
	character.hair_index = data["hair_index"]
	character.hair_color_index = data["hair_color_index"]
	character.mouth_index = data["mouth_index"]
	character.mouth_color_index = data["mouth_color_index"]
	character.brow_index = data["brow_index"]
	character.eye_color_index = data["eye_color_index"]
	character.eye_style_index = data["eye_style_index"]
	character.face_acc_index = data["face_acc_index"]
	character.pubic_hair_index = data["pubic_hair_index"]
	character.outfit = data["outfit"]
	character.outfit_colors = data["outfit_colors"]
	character.presets_indexes = data["presets_indexes"]
	return character


func read_dict(dict: Dictionary, key: String, def):
	if key in dict.keys():
		return dict[key]
	else:
		print_debug("The key " + key + " is missing from the dictionary")
		return def


func set_game_state(new_state: int):
	last_game_state = game_state
	game_state = new_state


func set_entity_story_index(entity_id: String, new_story: int):
	var entity_node = get_node(ENTITIES_PATHS[entity_id]) as EntityMachine
	if entity_node != null:
		entity_node.set_story_index(new_story)
		entity_node.update_story_events()
	
	
	for node in get_tree().get_nodes_in_group("location_manager"):
		if node.has_method("show_entities"):
			node.show_entities()


func get_entity_story_index(entity_id: String):
	var entity_node = get_node(GameData.ENTITIES_PATHS[entity_id]) as EntityMachine
	if entity_node != null:
		return entity_node.current_story_index
	else:
		return null


func get_entity(entity_id: String):
	var entity_node = get_node(GameData.ENTITIES_PATHS[entity_id]) as EntityMachine
	if entity_node != null:
		return entity_node
	else:
		return null


func get_area_manager(area_id: String):
	var entity_node = get_node(GameData.MANAAGERS_PATHS[area_id])
	if entity_node != null:
		return entity_node
	else:
		return null

func get_notification_manager():
	return get_node("/root/Game/NotificationNamager")

func sex_scene_player():
	return get_node("/root/SexScenes")


func get_area_name(index: int):
	match index:
		- 1:
			return "City"
			
		0:
			return "Home"
			
		1:
			return "Good Night Hotel"
		
		2:
			return "Gym"
			
		3:
			return "Supermarket"
		
		5:
			return "Sex Shop"
		
		6:
			return "Bar"
		
		7:
			return "Clothes Shop"
		
		10:
			return "Photo Studio"

func get_area_texture(index: int):
	match index:
		- 1:
			return null
			
		0:
			return load("res://Interface/Map/GFX/BuildingsButtons/SimpleHouse1Normal.png")
			
		1:
			return load("res://Interface/Map/GFX/BuildingsButtons/GNHNormal.png")
		
		2:
			return load("res://Interface/Map/GFX/BuildingsButtons/GymNormal.png")
			
		3:
			return load("res://Interface/Map/GFX/BuildingsButtons/SupermarketNormal.png")
		
		5:
			return load("res://Interface/Map/GFX/BuildingsButtons/SexShopNormal.png")
		
		6:
			return load("res://Interface/Map/GFX/BuildingsButtons/BarNormal.png")
		
		7:
			return load("res://Interface/Map/GFX/BuildingsButtons/ClothesSHopNormal.png")
		
		10:
			return load("res://Interface/Map/GFX/BuildingsButtons/studio_normal.png")


func pause():
	
	for part in get_tree().get_nodes_in_group("pause_menu"):
		if part is Node:
			(part as Node).queue_free()
	
	
	var p_m = pause_menu.instance()
	get_tree().current_scene.add_child(p_m)
	


class Bills:
	var my_bills = []
	
	func encode() -> Dictionary:
		var data = {}
		data["bills"] = my_bills
		return data
	
	
	func decode(data: Dictionary) -> void :
		if data.has("bills"):
			my_bills = data["bills"]
		else:
			print_debug("save dict did not have a needed key")
	
	func add_bill(bill_name: String, bill_price, bill_init_day: int, bill_delay: float = 30):
		randomize()
		var new_bill = {
			"id": randi() % 99999, 
			"name": bill_name, 
			"price": bill_price, 
			"init_day": bill_init_day, 
			"delay": bill_delay
		}
		
		my_bills.append(new_bill)
	
	func remove_bill(bill_id: int):
		for bill in my_bills:
			if my_bills["id"] == bill_id:
				my_bills.erase(bill)































class OutfitBag:
	
	var owned_outfits: = []
	var equipped_outfits = []
	
	
	
	func decode(dict: Dictionary) -> void :
		if dict.size() > 0:
			owned_outfits = dict["owned_outfits"]
			equipped_outfits = dict["equipped_outfits"]
		else:
			print_debug("loaded dict was empty")


	func encode():
		var data = {}
		data["owned_outfits"] = owned_outfits
		data["equipped_outfits"] = equipped_outfits
		return data


	func add_outfit(code: int):
		if not own_outfit(code):
			owned_outfits.append(code)
			return true
		else:
			return false


	func get_outfit_data(outfit) -> Outfit:
		return load(GameData.outfits_data[str(outfit)]) as Outfit


	func equip_outfit(outfit):
		
		if own_outfit(outfit):
			
			var outfit_data = get_outfit_data(outfit)
			
			if (outfit_data.type == Outfit.CLOTHES_TYPE.FULL_BODY):
				
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.NAKED)
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.FULL_BODY)
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.LEGS)
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.TOP)
			elif (outfit_data.type == Outfit.CLOTHES_TYPE.NAKED):
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.NAKED)
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.FULL_BODY)
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.LEGS)
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.TOP)
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.UNDERWEAR)
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.BRA)
			else:
				
				unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.NAKED)
				unequip_outfits_with_tag(outfit_data.type)
				
				if (outfit_data.type == Outfit.CLOTHES_TYPE.LEGS):
					unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.FULL_BODY)
				if (outfit_data.type == Outfit.CLOTHES_TYPE.TOP):
					unequip_outfits_with_tag(Outfit.CLOTHES_TYPE.FULL_BODY)
				
			
			equipped_outfits.append(outfit)
			Player.character.outfit = equipped_outfits
		else:
			print_debug("You tried to equip an oufit that you do not own")


	func unequip_outfit(code):
		if is_outfit_equipped(code):
			equipped_outfits.erase(code)


	func unequip_outfits_with_tag(tag):
		var outfits_to_remove = []
		
		for o in equipped_outfits:
			var d = get_outfit_data(o)
			if d.type == tag:
				outfits_to_remove.append(o)
		
		for otr in outfits_to_remove:
			equipped_outfits.erase(otr)


	func get_outfits_with_tag(tag):
		var output = []
		
		for o in owned_outfits:
			var d = get_outfit_data(o)
			if d.type == tag:
				output.append(o)
		
		return output
	
	
	func own_outfit(code: int):
		return code in owned_outfits
	
	
	func is_outfit_equipped(code):
		return code in equipped_outfits
	
	
	func is_naked():
		for outfit in equipped_outfits:
			var o_data = get_outfit_data(outfit)
			if o_data.type != Outfit.CLOTHES_TYPE.NAKED:
				return false
		
		return true
	
	
	func validate():
		for i in range(owned_outfits.size()):
			owned_outfits[i] = owned_outfits[i] as int
			
		for c in range(equipped_outfits.size()):
			equipped_outfits[c] = equipped_outfits[c] as int






























