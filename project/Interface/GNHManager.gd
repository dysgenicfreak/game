extends Node2D

enum EEVENTS{
	NORMAL = 0, 
	HALLOWEEN = 1, 
}

onready var buttons_container = get_parent().find_node("ClientsButtonsContainer")
onready var fuck_info = get_parent().find_node("FuckingDataInfo")
onready var floor_error = get_parent().find_node("FuckingFloorError")
onready var job_view = get_parent().find_node("JobView")
onready var job_completed = get_parent().find_node("JobCompleted")

export var reroll_cost = 5
var client_button = preload("res://Interface/ClientButton.tscn")
var worked_today: = false
var current_floor: = 1
var clients: = []

func _ready() -> void :
	GameData.connect("day_started", self, "reset")
	
func init():
	generate_customers()
	_on_Floor1_floor_selected(1)
	pass


func reset():
	worked_today = false
	generate_customers()

func generate_customers():
	
	clients = []
	var floors = 4
	for i in range(floors):
		
		var random_client = Customer.new()
		
		random_client.generate_actions(i + 1)
		
		random_client.generate()
		
		
		clients.append(random_client)
	
	update_clients()


func update_clients():
	job_view.visible = not worked_today
	job_completed.visible = worked_today
	
	var _client_button = get_parent().find_node("ClientButton")
	var shown_client = clients[current_floor - 1]
	_client_button.render(shown_client)
	get_parent().find_node("MFuckerRenderer").render(shown_client)
	
	

func save() -> Dictionary:
	var dict = {}
	dict["worked_today"] = worked_today
	return dict;


func load(data: Dictionary):
	
	worked_today = data["worked_today"]
	
	init()
	print("Manager : " + str(worked_today))


func get_guid():
	var n = find_node("GUID")
	assert (n != null)
	return find_node("GUID").my_guid


func _on_Floor1_floor_selected(index) -> void :
	current_floor = index
	floor_error.visible = current_floor > 1
	fuck_info.visible = current_floor <= 1
	
	update_clients()


func _on_RerollButton_pressed() -> void :
	
	if Player.money < reroll_cost:
		OkayDialgue.render("Error", "You do not have enough money!")
		yield(OkayDialgue, "result_done")
		return
		
	generate_customers()
	Player.money -= reroll_cost
	MusicManager.play_sfx("coinpop")
	GameData.emit_signal("update_counters")


func done():
	worked_today = true
