extends Node2D

export (bool) var override = false
export (int) var overrided_area
export (String) var overrided_scene

var backgrounds = {
	"-1": {
		"City1": "res://Dialogues/Backgrounds/City1BG.tscn", 
	}, 
	"0": {
		"default": "res://Dialogues/Backgrounds/HomeEntranceBG.tscn", 
		"HomeEntrance": "res://Dialogues/Backgrounds/HomeEntranceBG.tscn", 
		"HomeOutside": "res://Dialogues/Backgrounds/HomeOutsideBG.tscn", 
		"PlayersRoom": "res://Dialogues/Backgrounds/HomeRoomtBG.tscn", 
		"Upstairs": "res://Dialogues/Backgrounds/HomeUpstairsBG.tscn", 
		"RoomCloset": "res://Dialogues/Backgrounds/HomeRoomtBG.tscn", 
		"HomeBathroom": "res://Dialogues/Backgrounds/HomeBathroomBG.tscn", 
	}, 
	"1": {
		"GNHElevator": "res://Dialogues/Backgrounds/GNHEntranceBG.tscn", 
		"GNHEntrance": "res://Dialogues/Backgrounds/GNHEntranceBG.tscn", 
		"GNHFloor1": "res://Dialogues/Backgrounds/GNHFloor1BG.tscn", 
		"GNHVIPFloor": "res://Dialogues/Backgrounds/GNHVIPFlootBG.tscn", 
	}, 
	"2": {
		"GymEntrance": "res://Dialogues/Backgrounds/GymEntranceBG.tscn", 
		"GymPrivateLessons": "res://Dialogues/Backgrounds/GymEntranceBG.tscn", 
	}, 
	"3": {
		"SupermarketEntrance": "res://Dialogues/Backgrounds/SupermarketEntranceBG.tscn", 
		"SupermarketShift": "res://Dialogues/Backgrounds/SupermarketEntranceBG.tscn", 
		"SupermarketShop": "res://Dialogues/Backgrounds/SupermarketEntranceBG.tscn", 
	}, 
	"5": {
		
		"SexShopEntrance": "res://Dialogues/Backgrounds/SexShopEntranceBG.tscn", 
		"SexShopShop": "res://Dialogues/Backgrounds/SexShopEntranceBG.tscn", 
	}, 
	"6": {
		"BarOutside": "res://Dialogues/Backgrounds/BarOutsideBG.tscn", 
		"BarEntrance": "res://Dialogues/Backgrounds/BarEntranceBG.tscn", 
	}, 
	"10": {
		"PhotoStudioEntrance": "res://Dialogues/Backgrounds/PhotoStudioEntranceBG.tscn", 
		"PhotoStudioStudio": "res://Dialogues/Backgrounds/PhotoStudioStudioBG.tscn", 
		"PhotoStudioChangingRoom": "res://Dialogues/Backgrounds/PhotoStudioStudioBG.tscn", 
	}, 
}
func _ready() -> void :
	if not override:
		overrided_area = Player.my_area
		overrided_scene = Player.my_area_scene
		render()
	
	


func render():
	for child in get_children():
		child.queue_free()
	
	var background = load(backgrounds[str(overrided_area)][overrided_scene])
	add_child(background.instance())

func bring_upfront():
	for child in get_children():
		if child is Node2D:
			child.z_index = z_index
