extends Resource

class_name CustomCharacter

enum SKIN{
	SKIN_WHITE = 0, 
	SKIN_CAUCASIAN = 1, 
	SKIN_YELLOW = 2, 
	SKIN_BROWN = 3, 
	SKIN_BLACK = 4, 
}

var skins = [
	"#f7ddc4", 
	"#eed0b8", 
	"#f7e2ab", 
	"#efc796", 
	"#d09e7d", 
	"#cd9562", 
	"#ab8b64", 
	"#94623d", 
	"#885633", 
	"#b26949", 
	"#80492a", 
	"#503520", 
	"#575bc6", 
	"#72c657", 
	"#c65757", 
	]
	
	
var highlights = [
	1, 
	1, 
	1, 
	0.5, 
	0.35, 
]
	
	
var hair_styles = [
	0, 
	1, 
	2, 
	3, 
	4, 
	5, 
	6, 
	7, 
]

var brow_styles = [
	0, 
	1, 
	2, 
]

var eyes_styles = [
	0, 
	1, 
	2
]

var hair_colors = [
	"#1e1717", 
	"#2b2016", 
	"#6b4d32", 
	"#937933", 
	"#e7f56d", 
	"#eaff54", 
	"#f0718b", 
	"#ff3434", 
	"#d05eae", 
	"#83409e", 
	"#343c96", 
	"#e69731", 
	"#50f766", 
	"#f4ffdf", 
]

var eyes_colors = [
	"#b16c3e", 
	"#77cfff", 
	"#a36732", 
	"#72f17a", 
	"#4c4c4c", 
]

var mouth_colors = [
	"#fb8a8a", 
	"#f25050", 
	"#353030", 
	"#333654", 
	"#992287", 
	"#5c3732", 
]

var mouth_styles = [
	0, 1, 2
]

var ass_size = [0.9, 1, 1.1]
var boob_size = [0.9, 1, 1.2]
var pub_hair = [0, 1, 2]

var face_acc = [0, 1, 2, 3]

	
var skins_names = ["White", "Caucasian", "Asian", "Brown", "Black"]

export (String) var name = "Player"
export (int) var boob_size_index = 0
export (int) var ass_size_index = 0
export (SKIN) var skin_index = SKIN.SKIN_CAUCASIAN
export (int) var hair_index = 0
export (int) var hair_color_index = 0
export (int) var mouth_index = 0
export (int) var mouth_color_index = 0
export (int) var brow_index = 0
export (int) var eye_color_index = 0
export (int) var eye_style_index = 0
export (int) var face_acc_index = 0
export (int) var pubic_hair_index = 0
export (Array, int) var outfit = [0]
export (Dictionary) var presets_indexes = {}
export (Array, Color) var outfit_colors = [Color.darkcyan, Color.coral, Color.darkred, Color.indigo, Color.floralwhite]


func _init() -> void :
	
	build_outfits_data()
	


func build_outfits_data():
	for type in GameData.OUTFIT_CODES.values():
		var outfit_data: Outfit = load(GameData.outfits_data[str(type)])
		var custom_colors = outfit_data.presets[0].duplicate()
		for i in range(custom_colors.size()):
			custom_colors[i] = custom_colors[i].to_html()
		
		if not presets_indexes.has(str(type)):
			presets_indexes[str(type)] = {
				"preset_index": 0, 
				"custom_colors": custom_colors, 
				"use_custom": false, 
				}

func randomize_character():
	randomize()
	self.skin_index = randi() % (skins.size() - 3)
	self.hair_color_index = randi() % hair_colors.size()
	self.hair_index = randi() % hair_styles.size()
	self.brow_index = randi() % brow_styles.size()
	self.eye_color_index = randi() % eyes_colors.size()
	self.eye_style_index = randi() % eyes_styles.size()
	self.mouth_color_index = randi() % mouth_colors.size()
	self.mouth_index = randi() % mouth_styles.size()
	self.face_acc_index = randi() % face_acc.size()
	self.ass_size_index = randi() % ass_size.size()
	self.boob_size_index = randi() % boob_size.size()
	self.pubic_hair_index = randi() % pub_hair.size()
	

func get_skin_color():
	return skins[self.skin_index]
	
	
func get_hair_color():
	return hair_colors[self.hair_color_index]
	
	
func get_hair_style():
	return hair_styles[self.hair_index]
	
	
func get_brow_style():
	return brow_styles[self.brow_index]


func get_eye_color():
	return eyes_colors[self.eye_color_index]


func get_eye_style():
	return eyes_styles[self.eye_style_index]
	
	
func get_mouth_style():
	return mouth_styles[self.mouth_index]
	
	
func get_mouth_color():
	return mouth_colors[self.mouth_color_index]


func get_face_acc():
	return face_acc[self.face_acc_index]
	
func get_ass_size():
	return ass_size[self.ass_size_index]
	
func get_boob_size():
	return boob_size[self.boob_size_index]
	

func get_pubs_style():
	return pub_hair[self.pubic_hair_index]

func are_boobs_naked():
	var naked = true
	var bra = false
	var top = false
	for o in outfit:
		var o_data = load(GameData.outfits_data[str(o)]) as Outfit
		if o_data.type == Outfit.CLOTHES_TYPE.NAKED:
			naked = true
		if o_data.type == Outfit.CLOTHES_TYPE.BRA:
			bra = true
		if o_data.type == Outfit.CLOTHES_TYPE.TOP:
			top = true
		
	return naked and not bra and not top

func change_skin(inc: int):
	self.skin_index += inc
	
	if (self.skin_index < 0):
		self.skin_index = skins.size() - 1
	elif (self.skin_index >= skins.size()):
		self.skin_index = 0


func change_hair_color(inc: int):
	self.hair_color_index += inc
	
	if (self.hair_color_index < 0):
		self.hair_color_index = hair_colors.size() - 1
	elif (self.hair_color_index >= hair_colors.size()):
		self.hair_color_index = 0


func change_hair_style(inc: int):
	self.hair_index += inc
	
	if (self.hair_index < 0):
		self.hair_index = hair_styles.size() - 1
	elif (self.hair_index >= hair_styles.size()):
		self.hair_index = 0


func change_brow_style(inc: int):
	self.brow_index += inc
	
	if (self.brow_index < 0):
		self.brow_index = brow_styles.size() - 1
	elif (self.brow_index >= brow_styles.size()):
		self.brow_index = 0


func change_eyes_color(inc: int):
	self.eye_color_index += inc
	
	if (self.eye_color_index < 0):
		self.eye_color_index = eyes_colors.size() - 1
	elif (self.eye_color_index >= eyes_colors.size()):
		self.eye_color_index = 0


func change_eyes_style(inc: int):
	self.eye_style_index += inc
	
	if (self.eye_style_index < 0):
		self.eye_style_index = eyes_styles.size() - 1
	elif (self.eye_style_index >= eyes_styles.size()):
		self.eye_style_index = 0


func change_mouth_style(inc: int):
	self.mouth_index += inc
	
	if (self.mouth_index < 0):
		self.mouth_index = mouth_styles.size() - 1
	elif (self.mouth_index >= mouth_styles.size()):
		self.mouth_index = 0
		

func change_mouth_color(inc: int):
	self.mouth_color_index += inc
	
	if (self.mouth_color_index < 0):
		self.mouth_color_index = mouth_colors.size() - 1
	elif (self.mouth_color_index >= mouth_colors.size()):
		self.mouth_color_index = 0
		
	
	
func change_face_acc(inc):
	self.face_acc_index += inc
	
	if (self.face_acc_index < 0):
		self.face_acc_index = face_acc.size() - 1
	elif (self.face_acc_index >= face_acc.size()):
		self.face_acc_index = 0
		

func change_ass_size(inc):
	self.ass_size_index += inc
	
	if (self.ass_size_index < 0):
		self.ass_size_index = ass_size.size() - 1
	elif (self.ass_size_index >= ass_size.size()):
		self.ass_size_index = 0
		

func change_boob_size(inc):
	self.boob_size_index += inc
	
	if (self.boob_size_index < 0):
		self.boob_size_index = boob_size.size() - 1
	elif (self.boob_size_index >= boob_size.size()):
		self.boob_size_index = 0
