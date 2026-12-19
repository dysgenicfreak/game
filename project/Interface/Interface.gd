extends Control

signal render_character

signal map_changed

signal view_changed(view)


onready var hp_counter = find_node("HpCounter")
onready var fitness_counter = find_node("FitnessCounter")
onready var happiness_counter = find_node("HappinessCounter")
onready var hunger_counter = find_node("HungerCounter")
onready var energy_counter = find_node("EnergyCounter")
onready var money_counter = find_node("MoneyCounter")
onready var ui_container = $StatsContainer
onready var interface_windows = $StatsContainer / InterfaceWindows


func _ready():
	

	GameData.connect("update_counters", self, "update_counters")
	GameData.connect("show_ui", self, "_on_show_ui")
	
	interface_windows.hide()
	
	

func update_counters():
	




	Player.clamp_stats()
	hp_counter.update_value(Player.health as String)
	fitness_counter.update_value(Player.fitness as String)
	happiness_counter.update_value(Player.happiness as String)
	hunger_counter.update_value(Player.hunger as String)
	energy_counter.update_value(Player.energy as String)
	money_counter.update_value(Player.money as String)

func show_menu(show: = true):
	$Container.visible = show


func update_day():
	find_node("DayLabel").text = "Day " + str(Player.days) + " |"


func _on_StartWorkingButton_pressed():

	get_tree().change_scene("res://Scenes/JobsFinder.tscn")
	


func _on_ProfileView_render_character() -> void :
	emit_signal("render_character")


func _on_show_ui(show: bool):
	GameData.emit_signal("update_counters")
	ui_container.show(show)


func _on_PhoneButton_pressed() -> void :
	interface_windows.show_window(0)
	$"StatsContainer/InterfaceWindows/PhoneUI/Screen/".show_screen(0)
	$"StatsContainer/InterfaceWindows/PhoneUI/Screen/".check_gnh_app()


func _on_SettingsButton_pressed() -> void :
	interface_windows.hide()
	GameData.pause()


func _on_CharacterButton_pressed() -> void :
	interface_windows.show_window(1)
	
	$"StatsContainer/InterfaceWindows/CharacterUI/HBoxContainer/PlayerGraphicsHolder/PlayerGraphics".render_character(Player.character)


func _on_BagButton_pressed() -> void :
	interface_windows.show_window(2)



func check_notifications() -> void :
	var total = 0
	var pl = GameData.get_entity("player")
	if pl == null:
		return
	total += pl.get_new_tasks()
	total += pl.get_new_messages()
	$StatsContainer / ToolsPanel / PhoneBubble.set_nuumber(total)


func _on_PhoneUI_close_phone():
	interface_windows.hide()


func _on_SexCatalogue_close_catalogue():
	interface_windows.show_window(2)
