extends AreaManager

export (float) var open_time: = 10.0
export (float) var close_time: = 2.0


var worked_today = false
var total_served_clients: = 0
var total_served_clients_correctly: = 0
var total_earnings: = 0

func _ready():
	GameData.connect("update_time", self, "check_work")


func is_open():
	var open = (Player.time >= open_time) or (Player.time <= close_time)
	return open


func check_work():
	if not is_open():
		worked_today = false
	
func save():
	var data = .save()
	
	data["worked_today"] = worked_today
	data["total_served_clients"] = total_served_clients
	data["total_served_clients_correctly"] = total_served_clients_correctly
	data["total_earnings"] = total_earnings
	return data


func load(data):
	worked_today = GameData.read_dict(data, "worked_today", false)
	total_served_clients = GameData.read_dict(data, "total_served_clients", 0)
	total_served_clients_correctly = GameData.read_dict(data, "total_served_clients_correctly", 0)
	total_earnings = GameData.read_dict(data, "total_earnings", 0)

