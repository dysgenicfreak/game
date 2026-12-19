extends Resource

class_name SexPosition

enum ID{
	COWGIRL1 = 0, 
	DOGGYSTYLE1 = 1, 
	BJ1 = 2, 
	BOOBJOB1 = 3, 
	MISSIONARY1 = 4, 
}

enum TAGS{
	ORAL = 0, 
	VAGINAL = 1, 
	ANAL = 2, 
	FOREPLAY = 3, 
	LICK = 4, 
}

enum TYPE{
	DOGGYSTYLE = 0, 
	COWGIRL = 1, 
	BJ = 2, 
	BOOBJOB = 3, 
	BENTSPOON = 4, 
	MISSIONARY = 5, 
}


export (ID) var position_id
export (int) var position_min_tier = 1
export (int) var min_fitness = 0
export (SexScene.ID) var scene_id
export (String) var display_name
export (Array, TAGS) var position_tags
export (TYPE) var position_type
export (Texture) var position_icon
export (Texture) var position_thumbnail
export (Texture) var magazine_icon




static func get_position_data(index: int):
	
	var data = {
		ID.COWGIRL1: "res://Resources/SexPositions/0_Cowgirl_1.tres", 
		ID.DOGGYSTYLE1: "res://Resources/SexPositions/1_Doggystyle_1.tres", 
		ID.BJ1: "res://Resources/SexPositions/2_BJ_1.tres", 
		ID.BOOBJOB1: "res://Resources/SexPositions/3_Boob_job_1.tres", 
		ID.MISSIONARY1: "res://Resources/SexPositions/4_missionary_1.tres", 
	}
	if index in data.keys():
		return data[index]
	else:
		return null


static func get_position_name(index: int):
	var data = {
		ID.COWGIRL1: "Cowgirl", 
		ID.DOGGYSTYLE1: "Doggystyle", 
		ID.BJ1: "Blowjob", 
		ID.BOOBJOB1: "Boob job", 
		ID.MISSIONARY1: "Missionary anal", 
	}
	
	return data[index]


static func get_type_name(index: int):
	var data = {
		TYPE.DOGGYSTYLE: "Doggystyle", 
		TYPE.COWGIRL: "Cowgirl", 
		TYPE.BJ: "Blowjob", 
		TYPE.BOOBJOB: "Boob job", 
		TYPE.BENTSPOON: "Bent spoon", 
		TYPE.MISSIONARY: "Missionary"
	}
	
	return data[index]


static func get_tag_name(index: int):
	var data = {
		0: "Oral", 
		1: "Vaginal", 
		2: "Anal", 
		3: "Foreplay", 
		4: "Lick", 
	}
	return data[index]
