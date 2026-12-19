extends "res://Scripts/AreaManager.gd"

export (float) var open_time: = 7.0
export (float) var close_time: = 22.0

var worked_today = false
var eligible_outfits = [9]


var total_served_clients: = 0
var total_served_clients_correctly: = 0
var total_flashes: = 0
var total_earnings: = 0
var total_flash_earnings: = 0

func _ready() -> void :
	GameData.connect("day_started", self, "new_day_reset")
	
func new_day_reset():
	worked_today = false


func is_open() -> bool:
	return ((Player.time >= open_time) and Player.time <= close_time)


func check_achievements():
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	
	
	if total_flashes >= 20:
		pl.unlock_achievement(Achievements.IDS.FLASH_20_SUPERMARKET)
	
	if total_served_clients_correctly >= 10:
		pl.unlock_achievement(Achievements.IDS.SUPERMARKET_SERVE_10_CORRECT)
	
func save():
	var data = .save()
	
	data["worked_today"] = worked_today
	data["total_served_clients"] = total_served_clients
	data["total_served_clients_correctly"] = total_served_clients_correctly
	data["total_flashes"] = total_flashes
	data["total_earnings"] = total_earnings
	data["total_flash_earnings"] = total_flash_earnings
	return data


func load(data):
	worked_today = GameData.read_dict(data, "worked_today", false)
	total_served_clients = GameData.read_dict(data, "total_served_clients", 0)
	total_served_clients_correctly = GameData.read_dict(data, "total_served_clients_correctly", 0)
	total_flashes = GameData.read_dict(data, "total_flashes", 0)
	total_earnings = GameData.read_dict(data, "total_earnings", 0)
	total_flash_earnings = GameData.read_dict(data, "total_flash_earnings", 0)

