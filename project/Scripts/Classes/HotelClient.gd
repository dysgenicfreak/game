extends Node

class_name HotelClient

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
	]



export (String) var client_name
export (bool) var VIP = false
export (bool) var protected = true
export (int) var health = 70


export (int) var skin_index



func randomize_character():
	randomize()
	self.skin_index = randi() % skins.size()
	



func get_skin_color():
	return skins[skin_index]
