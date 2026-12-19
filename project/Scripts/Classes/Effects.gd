extends Resource

class_name Effects

enum ID{
	SEXY = 0, 
	ANAL_LOVER = 1, 
	STD = 2, 
	HAPPY = 3, 
	DRUNK = 4, 
	DEPRESSED = 5, 
	LAZY = 6, 
	HEALTHY = 7, 
	WEAK = 8, 
	TIRED = 9, 
}

export (ID) var effect_id
export (bool) var good_effect
export (String) var effect_name
export (String, MULTILINE) var effect_description
export (String, MULTILINE) var effect_condition
export (String) var notification_message

static func get_effect_data(index: int):
	var data = {
		ID.SEXY: "res://Resources/Effects/EFFECT_SEXY.tres", 
		ID.ANAL_LOVER: "res://Resources/Effects/EFFECT_ANAL_LOVER.tres", 
		ID.STD: "res://Resources/Effects/EFFECT_STD.tres", 
		ID.HAPPY: "res://Resources/Effects/EFFECT_HAPPY.tres", 
		ID.DRUNK: "res://Resources/Effects/EFFECT_DRUNK.tres", 
		ID.DEPRESSED: "res://Resources/Effects/EFFECT_DEPRESSED.tres", 
		ID.LAZY: "res://Resources/Effects/EFFECT_LAZY.tres", 
		ID.HEALTHY: "res://Resources/Effects/EFFECT_HEALTHY.tres", 
		ID.WEAK: "res://Resources/Effects/EFFECT_WEAK.tres", 
		ID.TIRED: "res://Resources/Effects/EFFECT_TIRED.tres", 
	}
	if index in data.keys():
		return data[index]
	
	return null
	
