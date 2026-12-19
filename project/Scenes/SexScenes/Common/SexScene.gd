extends Node

class_name SexScene

signal scene_finished

enum SCENE_TYPE{
	STORY, 
	HOTEL, 
}

enum ID{
	STORY_MATT_BOOB_FUCK = 101, 
	STORY_AURORA_01 = 102, 
	STORY_AMBER_01 = 103, 
	HOTEL_COWGIRL1 = 201, 
	HOTEL_DOGGYSTYLE1 = 202, 
	HOTEL_BJ_1 = 203, 
	HOTEL_BOOB_JOB_1 = 204, 
	HOTEL_ANAL_1 = 205, 
}

export (ID) var id
export (SCENE_TYPE) var type
var replay = false

func _ready() -> void :



	pass

func end_scene():
	emit_signal("scene_finished")


static func get_scene_path(id: int):
	var data = {
		ID.STORY_MATT_BOOB_FUCK: "res://Scenes/SexScenes/StoryScenes/Matt_BoobFuck/Matt_BoobFuck_SexScene.tscn", 
		ID.HOTEL_COWGIRL1: "res://Scenes/SexScenes/HotelScenes/Cowgirl1/Hotel_Cowgirl_1_Scene.tscn", 
		ID.HOTEL_DOGGYSTYLE1: "res://Scenes/SexScenes/HotelScenes/Doggystyle1/Hotel_Doggystyle1_scene.tscn", 
		ID.HOTEL_BJ_1: "res://Scenes/SexScenes/HotelScenes/Hotel_BJ_1/Hotel_Bj_1.tscn", 
		ID.HOTEL_BOOB_JOB_1: "res://Scenes/SexScenes/HotelScenes/Hotel_Boobjob_1/Hotel_BoobJob_1_Scene.tscn", 
		ID.HOTEL_ANAL_1: "res://Scenes/SexScenes/HotelScenes/Hotel_Anal_1/HotelAnalScene_1.tscn", 
		ID.STORY_AURORA_01: "res://Scenes/SexScenes/StoryScenes/CharAurora/Scene01_BoobPlay/Aurora_Scene01_BoobPlay.tscn", 
		ID.STORY_AMBER_01: "res://Scenes/SexScenes/StoryScenes/Amber/Amber_Shower_BoobPlay/Amber_Scene_01.tscn", 
	}
	
	return data[id]


static func get_scene_thumbnail(id: int):
	var data = {
		ID.STORY_AURORA_01: load("res://Interface/Gallery/gfx/ScenesThumbnails/aurora_01.png"), 
		ID.STORY_AMBER_01: load("res://Interface/Gallery/gfx/ScenesThumbnails/amber_01.png"), 
	}
	
	if id in data.keys():
		return data[id]
	else:
		breakpoint
		return null
