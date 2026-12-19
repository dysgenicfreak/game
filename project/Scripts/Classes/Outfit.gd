extends Resource

class_name Outfit

enum CLOTHES_TYPE{
	NAKED = - 1, 
	FULL_BODY = 0, 
	TOP = 1, 
	LEGS = 2, 
	ARMS = 3, 
	FOOT = 4, 
	UNDERWEAR = 5, 
	BRA = 6, 
	HAT = 7, 
	GLASSES = 8, 
}



export (int) var id
export (String) var outfit_group
export (Texture) var icon
export (int) var max_colors
export (String) var outfit_name
export (int) var outfit_price
export (CLOTHES_TYPE) var type
export (bool) var patreon_only = false

export (Array, String) var color_names
export (Array, Array, Color) var presets


